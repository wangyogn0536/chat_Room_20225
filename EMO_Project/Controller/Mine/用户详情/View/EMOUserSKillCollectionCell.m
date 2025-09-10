//
//  EMOUserSKillCollectionCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/9/6.
//

#import "EMOUserSKillCollectionCell.h"


@interface EMOUserSKillCollectionCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * skillImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel * priceLab;

@property(nonatomic,strong)UILabel * orderLab;


@end

@implementation EMOUserSKillCollectionCell
- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.bgView];
    self.bgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);
    self.bgView.cornerRadius=10;
    [self.bgView addSubview:self.skillImgView];

    self.skillImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 10)
    .topSpaceToView(self.bgView, 10)
    .bottomSpaceToView(self.bgView, 10)
    .widthIs(54);
    self.skillImgView.cornerRadius=10;

    [self.bgView addSubview:self.titleLab];
    
    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.skillImgView, 15)
    .topEqualToView(self.skillImgView)
    .rightSpaceToView(self.bgView, 15)
    .heightIs(17);

    [self.bgView addSubview:self.contentLab];
    self.contentLab.sd_resetLayout
    .leftSpaceToView(self.skillImgView, 15)
    .topSpaceToView(self.titleLab, 0)
    .rightSpaceToView(self.bgView, 15)
    .heightIs(16);
    
    [self.bgView addSubview:self.iconImgView];
    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.skillImgView, 15)
    .bottomEqualToView(self.skillImgView)
    .widthIs(13)
    .heightEqualToWidth();

    [self.bgView addSubview:self.priceLab];
    self.priceLab.sd_resetLayout
    .leftSpaceToView(self.iconImgView, 5)
    .centerYEqualToView(self.iconImgView)
    .heightIs(16);

    [self.priceLab setSingleLineAutoResizeWithMaxWidth:150];
    [self.bgView addSubview:self.orderLab];

    self.orderLab.sd_resetLayout
    .rightSpaceToView(self.bgView, 15)
    .centerYEqualToView(self.skillImgView)
    .widthIs(72)
    .heightIs(32);
    
    self.orderLab.circle=YES;

}
- (void)setDataModel:(EMOSkillModel *)dataModel
{
    _dataModel=dataModel;
    if (dataModel)
    {
        [self.skillImgView emo_AFImage:dataModel.skill_url placehoderImage:@" "];
        self.titleLab.text=dataModel.name;
        self.contentLab.text=dataModel.notice;
        
        self.priceLab.text=FORMAT(@"￥%@",dataModel.set_price);
    }
}

- (UIImageView *)skillImgView
{
    if (!_skillImgView)
    {
        _skillImgView =[UIImageView new];
        _skillImgView.contentMode=UIViewContentModeScaleAspectFill;
        _skillImgView.clipsToBounds=YES;
    }
    return _skillImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        [_iconImgView setImage:IMAGE(@"mine_jb")];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}
- (UILabel *)priceLab
{
    if (!_priceLab)
    {
        _priceLab=[UILabel labelWithFont:PFSCMedium(18) textColor:@"#FF6080" textAlignment:NSTextAlignmentLeft];
        _priceLab.text=@"0";
    }
    return _priceLab;
}

- (UILabel *)orderLab
{
    if (!_orderLab)
    {
        _orderLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _orderLab.backgroundColor=FCOLOR(@"#916BFE");
        _orderLab.text=@"立即下单";
        WS(weakSelf);
        [_orderLab addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (weakSelf.orderActionBlock)
            {
                weakSelf.orderActionBlock(weakSelf.dataModel);
            }
        }];
    }
    return _orderLab;
}
- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor = WhiteColor;

    }
    return _bgView;

}
@end
