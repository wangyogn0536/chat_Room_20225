//
//  EMOOrderInputView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOOrderInputView.h"

@interface EMOOrderInputView ()<UITextViewDelegate>

@property(nonatomic,strong)UITextView * textView;

@property(nonatomic,strong)UILabel * contentLab;

@end

@implementation EMOOrderInputView

-(instancetype)init
{
    if (self=[super init])
    {
        self.maxInputCount=40;
        self.canInput=NO;
        self.showNumLab=NO;
        self.backgroundColor=FCOLOR(@"#F4F5F7");
        [self addSubview:self.contentLab];
        [self addSubview:self.textView];

        self.textView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(15, 15, 40, 15));
        self.contentLab.sd_layout
        .rightSpaceToView(self, 15)
        .bottomSpaceToView(self, 10)
        .heightIs(18);
        [self.contentLab setSingleLineAutoResizeWithMaxWidth:100];
        [self.contentLab setHidden:YES];

    }
    return self;
}
- (void)setPlaceHolderStr:(NSString *)placeHolderStr
{
    self.textView.placeholder=placeHolderStr;
}
- (void)setMaxInputCount:(NSInteger)maxInputCount
{
    _maxInputCount=maxInputCount;
    self.contentLab.text=FORMAT(@"0/%ld",self.maxInputCount);
}
- (void)setTextStr:(NSString *)textStr
{
    _textStr=textStr;
    self.textView.text=KIFISNULL(textStr);
    self.contentLab.text=FORMAT(@"%ld/%ld",textStr.length,self.maxInputCount);

}
- (void)setShowNumLab:(BOOL)showNumLab
{
    [self.contentLab setHidden:!showNumLab];
}
- (BOOL)textViewShouldBeginEditing:(UITextView *)textView
{
    if (!self.canInput) {
        return NO;
    }
    return YES;

}
- (void)textViewDidChange:(UITextView *)textView{
    
    self.contentLab.text=FORMAT(@"%ld/%ld",[NSString stringLengthOfEmojiString:textView.text],self.maxInputCount);
    
    self.inputStr=textView.text;
}
- (void)textViewDidEndEditing:(UITextView *)textView
{
    if (self.inputBlock) {
        self.inputBlock(textView.text);
    }
}


- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text
{
    if ([text isEqualToString:@"\n"]) {
        return NO;
    }
    
    NSString *toBeString = [NSString stringWithFormat:@"%@%@",textView.text,text];
    
    if ([NSString stringLengthOfEmojiString:toBeString] > _maxInputCount) {
        HUD(@"超过最大字数限制");
        self.textView.text=[NSString clipEmojiString:toBeString ByLimit:_maxInputCount];
        self.contentLab.text=FORMAT(@"%ld/%ld",[NSString stringLengthOfEmojiString:self.textView.text],self.maxInputCount);

        return NO;
    }else{
        self.contentLab.text=FORMAT(@"%ld/%ld",[NSString stringLengthOfEmojiString:self.textView.text],self.maxInputCount);
        return YES;
    }
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#C1C1C1" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}

- (UITextView *)textView
{
    if (!_textView)
    {
        _textView=[UITextView new];
        _textView.placeholderColor=FCOLOR(@"#C1C1C1");
        _textView.textColor=FCOLOR(@"#999999");
        _textView.textAlignment=NSTextAlignmentLeft;
        _textView.font=PFSCRegular(17);
        _textView.delegate=self;
        _textView.backgroundColor=KClearColor;

    }
    return _textView;
}

@end
