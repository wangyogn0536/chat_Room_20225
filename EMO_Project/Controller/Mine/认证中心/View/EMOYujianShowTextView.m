//
//  EMOYujianShowTextView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOYujianShowTextView.h"

#import "EMOOrderInputView.h"

@interface EMOYujianShowTextView ()

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)EMOOrderInputView * textView;

@end

@implementation EMOYujianShowTextView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.titleLab];
        [self addSubview:self.textView];

        self.titleLab.sd_layout
        .leftSpaceToView(self, 20)
        .topSpaceToView(self, 5)
        .heightIs(25);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:100];

        self.textView.sd_layout
        .leftSpaceToView(self, 20)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.titleLab, 5)
        .heightIs(130);

    }
    return self;
}
- (void)setContentStr:(NSString *)contentStr
{
    self.textView.textStr=KIFISNULL(contentStr);
    self.inputStr=contentStr;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(15) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"展示文案";
    }
    return _titleLab;
}
- (EMOOrderInputView *)textView
{
    if (!_textView) {
        _textView=[EMOOrderInputView new];
        _textView.showNumLab=YES;
        _textView.canInput=YES;
        _textView.maxInputCount=30;
        _textView.placeHolderStr=@"请输入文案内容";
        WS(weakSelf);
        _textView.inputBlock = ^(NSString * _Nonnull textStr) {
            weakSelf.inputStr=textStr;
        };
    }
    return _textView;
}

@end
