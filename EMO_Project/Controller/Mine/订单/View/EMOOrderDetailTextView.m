//
//  EMOOrderDetailTextView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOOrderDetailTextView.h"

@interface EMOOrderDetailTextView ()

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UIImageView * tipImgView;

@end

@implementation EMOOrderDetailTextView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=WhiteColor;

        [self addSubview:self.titleLab];
        [self addSubview:self.contentLab];
        [self addSubview:self.tipImgView];

        self.titleLab.sd_layout
        .leftSpaceToView(self, 20)
        .centerYEqualToView(self)
        .heightIs(23);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:100];
        
        self.contentLab.sd_layout
        .leftSpaceToView(self.titleLab, 14)
        .centerYEqualToView(self)
        .heightIs(23);
        [self.contentLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

        self.tipImgView.sd_layout
        .leftSpaceToView(self.contentLab, 5)
        .centerYEqualToView(self)
        .heightIs(15)
        .widthEqualToHeight();

        [self.tipImgView setHidden:YES];
    }
    return self;
}
- (void)setIsCopy:(BOOL)isCopy
{
    _isCopy =isCopy;
    [self.tipImgView setHidden:!isCopy];
}
- (void)setTitleStr:(NSString *)titleStr
{
    self.titleLab.text=KIFISNULL(titleStr);
}
- (void)setContentStr:(NSString *)contentStr
{
    self.contentLab.text=KIFISNULL(contentStr);
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}
- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        [_tipImgView setImage:IMAGE(@"卡片-4")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFit;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}


@end
