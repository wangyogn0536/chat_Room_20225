//
//  EMOEmoInputView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOEmoInputView.h"

@interface EMOEmoInputView ()<UITextViewDelegate>

@property (nonatomic, strong) UIImageView   * inputBgImgView;

@property (nonatomic, strong) UIButton   * lingGanBtn;

@property (nonatomic, strong) UITextView *textView;

@property (nonatomic, strong) UIButton   * sendBtn;

@end
@implementation EMOEmoInputView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.inputBgImgView];
        [self addSubview:self.lingGanBtn];
        [self addSubview:self.textView];
        [self addSubview:self.sendBtn];
        
        self.inputBgImgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        
        [self.inputBgImgView addSubview:self.lingGanBtn];
        self.lingGanBtn.sd_layout
        .rightSpaceToView(self.inputBgImgView, 15)
        .topSpaceToView(self.inputBgImgView, 15)
        .heightIs(40)
        .widthIs(65);
        
        [self.inputBgImgView addSubview:self.sendBtn];
        self.sendBtn.sd_layout
        .bottomSpaceToView(self.inputBgImgView, 30)
        .centerXEqualToView(self.inputBgImgView)
        .widthIs(160)
        .heightIs(48);
        self.sendBtn.circle=YES;
        
        self.sendBtn.alpha=.37;
        self.sendBtn.enabled=NO;

        [self.inputBgImgView addSubview:self.textView];
        self.textView.sd_layout
        .rightSpaceToView(self.inputBgImgView, 24)
        .leftSpaceToView(self.inputBgImgView, 24)
        .topSpaceToView(self.lingGanBtn, 10)
        .bottomSpaceToView(self.sendBtn, 30);

    }
    return self;
}
-(void)textResignFirstResponder
{
    [self.textView resignFirstResponder];
}
- (void)setInputStr:(NSString *)inputStr
{
    _inputStr=inputStr;
    
    [self.textView setText:inputStr];

    self.sendBtn.alpha=1;
    self.sendBtn.enabled=YES;

}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text
{
    NSString *str = nil;
    str = [NSString stringWithFormat:@"%@", textView.text];
    if (str.length > 20) {
        textView.text = [str substringToIndex:20];
        HUD(@"已达输入上限");
        return NO;
    }

    return YES;

}
- (void)textViewDidChange:(UITextView *)textView
{
    if (!KStringIsNull(textView.text))
    {
        self.sendBtn.alpha=1;
        self.sendBtn.enabled=YES;
    }else
    {
        self.sendBtn.alpha=.37;
        self.sendBtn.enabled=NO;
    }
    if (self.contentBlock) {
        self.contentBlock(textView.text);
    }
}
- (NSUInteger)charactersNumber:(NSString *)string {
    NSUInteger asciiLength = 0;
    for (NSUInteger i = 0; i < string.length; i++) {
        unichar uc = [string characterAtIndex: i];
        asciiLength += isascii(uc) ? 1 : 2;
    }
    return asciiLength;
}


#pragma mark lazy
- (UIImageView *)inputBgImgView
{
    if (!_inputBgImgView)
    {
        _inputBgImgView =[UIImageView new];
        _inputBgImgView.image=IMAGE(@"纸张");

        _inputBgImgView.contentMode=UIViewContentModeScaleAspectFill;
        _inputBgImgView.clipsToBounds=YES;
        _inputBgImgView.userInteractionEnabled=YES;
    }
    return _inputBgImgView;
}


- (UIButton *)lingGanBtn
{
    if (!_lingGanBtn)
    {
        _lingGanBtn=[UIButton buttonWithTitle:@"小灵感" titleColor:@"#774200" font:PFSCRegular(13)];
        [_lingGanBtn setImage:IMAGE(@"小灵感icon-关闭") forState:UIControlStateSelected];
        [_lingGanBtn setImage:IMAGE(@"小灵感icon开") forState:UIControlStateNormal];
        
        [_lingGanBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:2];
        WS(weakSelf);
        [_lingGanBtn addTouchHandler:^(UIButton * _Nonnull button) {
            button.selected=!button.selected;
            if (weakSelf.lgStatesChangeBlock)
            {
                weakSelf.lgStatesChangeBlock(button.selected);
            }
        }];
    }
    return _lingGanBtn;
}
- (UITextView *)textView
{
    if (!_textView)
    {
        _textView=[UITextView new];
        _textView.placeholder=@"写下你的emo情绪瞬间，开心/孤独/疑惑...";
        _textView.placeholderColor=FCOLOR(@"#D2C0A5");
        _textView.textColor=FCOLOR(@"#774200");
        _textView.textAlignment=NSTextAlignmentLeft;
        _textView.font=PFSCRegular(17);
        _textView.delegate=self;
        _textView.backgroundColor=KClearColor;

    }
    return _textView;
}
- (UIButton *)sendBtn
{
    if (!_sendBtn)
    {
        _sendBtn=[UIButton buttonWithTitle:@"去吧，小纸条" titleColor:@"#F4F7FC" font:PFSCRegular(16)];
        [_sendBtn setBackgroundColor:FCOLOR(@"#786BF7")];
        WS(weakSelf);
        [_sendBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.publicBlock) {
                weakSelf.publicBlock();
            }
        }];
    }
    return _sendBtn;
}

@end
