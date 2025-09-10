//
//  EMOGoOrderRemarkView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOGoOrderRemarkView.h"


@interface EMOGoOrderRemarkView ()

@property(nonatomic,strong)UILabel * titleLab;


@end

@implementation EMOGoOrderRemarkView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.titleLab];
        [self addSubview:self.textView];

        self.titleLab.sd_layout
        .leftSpaceToView(self, 20)
        .topSpaceToView(self, 5)
        .heightIs(23);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:100];

        self.textView.sd_layout
        .leftSpaceToView(self, 20)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.titleLab, 5)
        .heightIs(176);
        self.textView.cornerRadius=15;

    }
    return self;
}
- (void)setContentStr:(NSString *)contentStr
{
    self.textView.textStr=KIFISNULL(contentStr);
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"期望备注";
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
        _textView.placeHolderStr=@"填写您的备注信息（选填）";
    }
    return _textView;
}
@end
