//
//  EMOShopSinglePriceView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOShopSinglePriceView.h"

@interface EMOShopSinglePriceView ()
@property(nonatomic,strong)UIView *bgView;


@end
@implementation EMOShopSinglePriceView

-(instancetype)init
{
    if (self=[super init])
    {
        
        [self addSubview:self.bgView];

        self.bgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        
        [self.bgView addSubview:self.titleLab];
        [self.bgView addSubview:self.subTitleLab];

        self.titleLab.sd_layout
        .leftSpaceToView(self.bgView, 10)
        .rightSpaceToView(self.bgView, 10)
        .topSpaceToView(self.bgView, 15)
        .heightIs(23);
        
        self.subTitleLab.sd_layout
        .leftSpaceToView(self.bgView, 10)
        .rightSpaceToView(self.bgView, 10)
        .topSpaceToView(self.titleLab, 0)
        .heightIs(23);

        
        self.bgView.borderColor=FCOLOR(@"#D6D6D6");
        self.bgView.borderWidth=.5;
        self.bgView.cornerRadius=10;
    }
    return self;
}

- (void)setIsSelect:(BOOL)isSelect
{
    if (isSelect)
    {
        [self.titleLab setTextColor:FCOLOR(@"#000000")];
        [self.subTitleLab setTextColor:FCOLOR(@"#000000")];
        self.bgView.borderColor=[UIColor colorWithHexString:@"#916BFE" alpha:.5];
        self.bgView.backgroundColor=FCOLOR(@"#916BFE");
    }else
    {
        [self.titleLab setTextColor:FCOLOR(@"#999999")];
        [self.subTitleLab setTextColor:FCOLOR(@"#999999")];
        self.bgView.backgroundColor=FCOLOR(@"#ffffff");
        self.bgView.borderColor=FCOLOR(@"#D6D6D6");
    }
}

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
    }
    return _bgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(15) textColor:@"#999999" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}
- (UILabel *)subTitleLab
{
    if (!_subTitleLab)
    {
        _subTitleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#999999" textAlignment:NSTextAlignmentCenter];
    }
    return _subTitleLab;
}


@end
