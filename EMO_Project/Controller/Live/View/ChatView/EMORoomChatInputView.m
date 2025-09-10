//
//  EMORoomChatInputView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMORoomChatInputView.h"
#import "HPGrowingTextView.h"

@interface EMORoomChatInputView ()<HPGrowingTextViewDelegate,EMOBaseViewDelegate>

@property (weak, nonatomic) IBOutlet NSLayoutConstraint *backViewBottomHCons;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *backViewHCons;
@property (weak, nonatomic) IBOutlet UIView *backView;
@property (weak, nonatomic) IBOutlet HPGrowingTextView *textView;
@property (weak, nonatomic) IBOutlet UIButton *emojiBtn;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    ID;

@end

@implementation EMORoomChatInputView

- (instancetype)init
{
    self = [[NSBundle mainBundle]loadNibNamed:@"EMORoomChatInputView" owner:self options:nil][0];
    if (self) {
        
        self.hidden = YES;
        
        self.backgroundColor = RGBS(0xffffff, 0.01);
        
        self.backViewBottomHCons.constant = -kTabBottomHeight-47;
        
        [self initViewUI];
        
        [self addTarget:self action:@selector(closeAction)];
        
    }
    return self;
}

- (void)inputAction:(NSString *)atName isEmoji:(BOOL)isEmoji{
    self.hidden = NO;
    
    if (atName.length > 0) {
        [self prepareFor:atName];
    }
    
    if (isEmoji) {
        EMOEmojiView *emojiView = [[EMOEmojiView alloc]initGif:YES];
        emojiView.frame = FRAME(0, 0, KSCREEN_W, 315 + kTabBottomHeight);
        emojiView.delegate = self;
        
        self.textView.internalTextView.inputView = emojiView;
        [self.textView.internalTextView reloadInputViews];
        
        self.emojiBtn.selected = YES;
    }

    [self.textView.internalTextView becomeFirstResponder];
}

- (void)lockPwdInputAction:(NSString *)lockStr ID:(NSInteger)ID{
    self.hidden = NO;
    [_textView becomeFirstResponder];
    
    _textView.text = lockStr;
    _ID = ID;
}

#pragma mark - Push

- (void)prepareFor:(NSString *)name
{
    // 去选择@的人
    [self.textView.internalTextView unmarkText];
    NSInteger index = self.textView.text.length;

    if (self.textView.isFirstResponder)
    {
        index = self.textView.selectedRange.location + self.textView.selectedRange.length;
    }

    UITextView *textView = self.textView.internalTextView;

    NSString *insertString = [NSString stringWithFormat:kATFormat,name];
    NSMutableString *string = [NSMutableString stringWithString:textView.text];
    [string insertString:insertString atIndex:index];
    self.textView.text = string;

    textView.selectedRange = NSMakeRange(index + insertString.length, 0);
}



- (void)closeAction{
    [_textView resignFirstResponder];
}

- (void)initViewUI{
    self.textView.placeholder = @"说点什么，或者长按其他人头像试试~";
    self.textView.placeholderColor = FCOLOR(@"#A0A0A0");
    self.textView.delegate = self;
    self.textView.font = PFSCMedium(13);
    self.textView.enablesReturnKeyAutomatically = YES;
    self.textView.returnKeyType = UIReturnKeySend;
    self.textView.enablesReturnKeyAutomatically = YES;
    
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillShow:) name:UIKeyboardWillShowNotification object:nil];
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(keyboardWillHide:) name:UIKeyboardWillHideNotification object:nil];
}


#pragma mark - UIKeyboardNotification

- (void)keyboardWillShow:(NSNotification *)notification
{
    CGRect endRect = [[notification.userInfo objectForKey:UIKeyboardFrameEndUserInfoKey] CGRectValue];
    
    [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        self.backViewBottomHCons.constant = endRect.size.height - kTabBottomHeight;
        [self layoutIfNeeded];
    } completion:nil];
}

- (void)keyboardWillHide:(NSNotification *)notification
{
    [UIView animateWithDuration:0.25 delay:0 options:UIViewAnimationOptionCurveEaseInOut animations:^{
        self.backViewBottomHCons.constant = -kTabBottomHeight-47;
        [self layoutIfNeeded];
    } completion:^(BOOL finished) {
        self.hidden = YES;
        self.ID = 0;
    }];
}

#pragma mark - UITextViewDelegate

- (void)growingTextView:(HPGrowingTextView *)growingTextView willChangeHeight:(float)height
{
    self.backViewHCons.constant = height + 12;
}

- (BOOL)growingTextViewShouldReturn:(HPGrowingTextView *)growingTextView
{
    [self.textView resignFirstResponder];
    return YES;
}

- (BOOL)growingTextView:(HPGrowingTextView *)growingTextView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text
{
    if ([text isEqualToString:@""])
    {
        return [self deleteTextAction:growingTextView shouldChangeTextInRange:range];
    }
    
    //判断是回车键就发送出去
    if ([text isEqualToString:@"\n"])
    {
        NSArray *matches = [self findAllAt];
        
        NSDictionary *dict = @{
            @"title":self.textView.internalTextView.text,
            @"at":matches
        };
        
        if (matches.count > 0) {
            
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatATSend, dict);

        }else{
            
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatSend, @{ @"title":self.textView.internalTextView.text });

        }
        
        NSDictionary *redDict = @{
            @"id":@(self.ID),
            @"lock_pwd":self.textView.internalTextView.text
        };
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomKouLingSend, redDict);
        
        self.textView.text = @" ";

        [self.textView resignFirstResponder];
                
        self.ID = 0;
        return NO;
    }
    
    return YES;
}

- (BOOL)deleteTextAction:(HPGrowingTextView *)growingTextView shouldChangeTextInRange:(NSRange)range{

    NSRange selectRange = growingTextView.selectedRange;
    if (selectRange.length > 0)
    {
        //用户长按选择文本时不处理
        return YES;
    }
    
    // 判断删除的是一个@中间的字符就整体删除
    NSMutableString *string = [NSMutableString stringWithString:growingTextView.text];
    NSArray *matches = [self findAllAt];
    
    BOOL inAt = NO;
    NSInteger index = range.location;
    for (NSTextCheckingResult *match in matches)
    {
        NSRange newRange = NSMakeRange(match.range.location + 1, match.range.length - 1);
        if (NSLocationInRange(range.location, newRange))
        {
            inAt = YES;
            index = match.range.location;
            [string replaceCharactersInRange:match.range withString:@""];
            break;
        }
    }
    
    if (inAt)
    {
        growingTextView.text = string;
        growingTextView.selectedRange = NSMakeRange(index, 0);
        return NO;
    }
    
    return YES;
}

- (NSRange)lastRange:(NSString *)str {

    NSRange lastRange = [str rangeOfComposedCharacterSequenceAtIndex:str.length-1];

    return lastRange;

}


- (void)growingTextViewDidChange:(HPGrowingTextView *)growingTextView
{
    UITextRange *selectedRange = growingTextView.internalTextView.markedTextRange;
    NSString *newText = [growingTextView.internalTextView textInRange:selectedRange];

    if (newText.length < 1)
    {
        // 高亮输入框中的@
        UITextView *textView = self.textView.internalTextView;
        NSRange range = textView.selectedRange;
        
        NSMutableAttributedString *string = [[NSMutableAttributedString alloc] initWithString:textView.text];
        [string addAttribute:NSForegroundColorAttributeName value:[UIColor blackColor] range:NSMakeRange(0, string.string.length)];
        
        NSArray *matches = [self findAllAt];
        
        for (NSTextCheckingResult *match in matches)
        {
            [string addAttribute:NSForegroundColorAttributeName value:[UIColor blackColor] range:NSMakeRange(match.range.location, match.range.length - 1)];
        }
        
        textView.attributedText = string;
        textView.selectedRange = range;
    }
}

- (void)growingTextViewDidChangeSelection:(HPGrowingTextView *)growingTextView
{
    // 光标不能点落在@词中间
    NSRange range = growingTextView.selectedRange;
    if (range.length > 0)
    {
        // 选择文本时可以
        return;
    }
    
    NSArray *matches = [self findAllAt];
    
    for (NSTextCheckingResult *match in matches)
    {
        NSRange newRange = NSMakeRange(match.range.location + 1, match.range.length - 1);
        if (NSLocationInRange(range.location, newRange))
        {
            growingTextView.internalTextView.selectedRange = NSMakeRange(match.range.location + match.range.length, 0);
            break;
        }
    }
}


#pragma mark - Private

- (NSArray<NSTextCheckingResult *> *)findAllAt
{
    // 找到文本中所有的@
    NSString *string = self.textView.text;
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:kATRegular options:NSRegularExpressionCaseInsensitive error:nil];
    NSArray *matches = [regex matchesInString:string options:NSMatchingReportProgress range:NSMakeRange(0, [string length])];
    return matches;
}

- (IBAction)emojiSendAction:(UIButton *)sender {
    
    if (!sender.selected) { // 表情键盘
        
        EMOEmojiView *emojiView = [[EMOEmojiView alloc]initGif:YES];
        emojiView.frame = FRAME(0, 0, KSCREEN_W, 315 + kTabBottomHeight);
        emojiView.delegate = self;
        
        self.textView.internalTextView.inputView = emojiView;
        [self.textView.internalTextView reloadInputViews];
        [self.textView.internalTextView becomeFirstResponder];

    }else{
        
        self.textView.internalTextView.inputView = nil;
        [self.textView.internalTextView reloadInputViews];
        [self.textView.internalTextView becomeFirstResponder];
        
    }
    sender.selected = !sender.selected;
}

// face im message
- (void)_viewSelect:(id)view index:(NSInteger)index{
    
    
    if (index == 0) {
        
        NSDictionary *giftDic = (NSDictionary *)view;
        
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatSendGif, giftDic);
        [_textView resignFirstResponder];


    }else if (index == 1){ // 添加表情
        
        NSString *emoji = (NSString *)view;
        [_textView setText:[_textView.text stringByAppendingString:emoji]];
        
        
    }else if (index == 2){ // 删除
        
//        NSRange range = [self.textView.internalTextView selectedRange];
//        [self deleteTextAction:self.textView shouldChangeTextInRange:range];
//
//        else{
            
        if (self.textView.text.length > 0) {
            
            NSUInteger location = self.textView.selectedRange.location;
            NSString *head = [self.textView.text substringToIndex:location];
            
            if (location > 0) {
                NSMutableString *str = [NSMutableString stringWithFormat:@"%@",self.textView.text];

                [self lastRange:head];

                [str deleteCharactersInRange:[self lastRange:head]];

                self.textView.text = str;

                self.textView.selectedRange = NSMakeRange([self lastRange:head].location,0);
                
            }
            
        }

        
    }else if(index == 3){ // 发送
        
        if (self.textView.internalTextView.text.length == 0) {
            HUD(@"请输入聊天内容");
            return;
        }
        
        NSArray *matches = [self findAllAt];
        NSDictionary *dict = @{
            @"title":self.textView.internalTextView.text,
            @"at":matches
        };
        
        if (matches.count > 0) {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatATSend, dict);
        }else{
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatSend, @{ @"title":self.textView.internalTextView.text });
        }
        _textView.text = @" ";
        [_textView resignFirstResponder];
    }

}



@end
