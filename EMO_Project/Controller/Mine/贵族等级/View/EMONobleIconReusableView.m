//
//  EMONobleIconReusableView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import "EMONobleIconReusableView.h"

@interface EMONobleIconReusableView ()

@property(nonatomic,strong)UIImageView * iconImgView;


@property(nonatomic,strong)UIImageView * ruleImgView;

@end

@implementation EMONobleIconReusableView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {

        
        [self addSubview:self.ruleImgView];

        self.ruleImgView.sd_resetLayout
        .centerXEqualToView(self)
        .bottomSpaceToView(self, 16)
        .heightIs(16)
        .widthIs(111);

        [self addSubview:self.iconImgView];
        self.iconImgView.sd_resetLayout
        .topSpaceToView(self, 10)
        .centerXEqualToView(self)
        .heightIs(160)
        .widthIs(160);
    }
    return self;
}
- (void)setModel:(EMONobleModel *)model
{
    _model=model;
    [self.iconImgView sd_setImageWithURL:URL(model.icon_url)];
}

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _iconImgView;
}

- (UIImageView *)ruleImgView
{
    if (!_ruleImgView)
    {
        _ruleImgView =[UIImageView new];
        _ruleImgView.contentMode=UIViewContentModeScaleAspectFill;
        _ruleImgView.image=IMAGE(@"EMO_mine_95");
    }
    return _ruleImgView;
}


@end
