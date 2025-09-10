//
//  EMOYuJianTipView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOYuJianTipView.h"

@interface EMOYuJianTipView ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel *titleLab;

@property(nonatomic,strong)UILabel *subTitleLab;

@end
@implementation EMOYuJianTipView

-(instancetype)init
{
    if (self=[super init])
    {
        
        [self addSubview:self.bgView];

        self.bgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);

        [self.bgView addSubview:self.iconImgView];
        
        self.iconImgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        [self.bgView addSubview:self.titleLab];
        self.titleLab.sd_resetLayout
        .leftSpaceToView(self.bgView, 15)
        .rightSpaceToView(self.bgView, 15)
        .topSpaceToView(self.bgView, 20)
        .heightIs(23);

        [self.bgView addSubview:self.subTitleLab];
        self.subTitleLab.sd_resetLayout
        .leftSpaceToView(self.bgView, 15)
        .rightSpaceToView(self.bgView, 15)
        .topSpaceToView(self.titleLab, 0)
        .autoHeightRatio(0);
        self.subTitleLab.numberOfLines=0;


    }
    return self;
}

- (void)setTipStr:(NSString *)tipStr
{
    self.subTitleLab.text=tipStr;
    
    
}

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
    }
    return _bgView;
}
- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView=[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.userInteractionEnabled=YES;
        [_iconImgView setImage:IMAGE(@"对话框")];
    }
    return _iconImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"送个开场小炒，如此开场可得我真传";
    }
    return _titleLab;
}


- (UILabel *)subTitleLab
{
    if (!_subTitleLab)
    {
        _subTitleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _subTitleLab;
}

@end
