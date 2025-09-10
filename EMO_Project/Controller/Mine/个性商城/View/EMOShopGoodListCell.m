//
//  EMOShopGoodListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/5.
//

#import "EMOShopGoodListCell.h"

@interface EMOShopGoodListCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * iconImgView;
@property(nonatomic,strong)UIImageView * tipImgView;


@property(nonatomic,strong)UILabel * goodsNameLab;

@property(nonatomic,strong)UIButton * priceView;


@end

@implementation EMOShopGoodListCell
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

    self.bgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView, 15)
    .rightSpaceToView(self.contentView, 0)
    .bottomEqualToView(self.contentView);
    self.bgView.cornerRadius=10;
    self.bgView.borderWidth=1.5;
    self.bgView.borderColor=FCOLOR(@"#ffffff");

    [self.bgView addSubview:self.iconImgView];

    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .topSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .heightIs(93);
    
    [self.iconImgView addSubview:self.tipImgView];

    self.tipImgView.sd_resetLayout
    .leftSpaceToView(self.iconImgView, 9)
    .topSpaceToView(self.iconImgView, 9)
    .widthIs(10)
    .heightIs(12);
    [self.tipImgView setHidden:YES];

    [self.bgView addSubview:self.goodsNameLab];

    self.goodsNameLab.sd_resetLayout
    .leftSpaceToView(self.bgView, 5)
    .rightSpaceToView(self.bgView, 5)
    .topSpaceToView(self.iconImgView, 5)
    .heightIs(20);
    
    [self.bgView addSubview:self.priceView];

    self.priceView.sd_resetLayout
    .leftSpaceToView(self.bgView, 5)
    .rightSpaceToView(self.bgView, 5)
    .topSpaceToView(self.goodsNameLab, 0)
    .heightIs(20);

}
- (void)setDataModel:(EMODecorateModel *)dataModel
{
    _dataModel=dataModel;
    
    [self.iconImgView emo_AFImage:dataModel.static_url placehoderImage:@" "];

    self.goodsNameLab.text=dataModel.name;
    
    if (!CheckArrayNull(dataModel.price)) {
        
        EMODecoratePriceModel * priceModel =dataModel.price.firstObject;
        
        if (dataModel.kind == 1) {
            // 活动
            [self.priceView setTitle:FORMAT(@"%ld天", priceModel.time) forState:0];
        }else {
            [self.priceView setTitle:FORMAT(@"%ld/%ld天", priceModel.price, priceModel.time) forState:0];
        }
    }
    
    if (self.selectIndex)
    {
        self.bgView.borderColor=FCOLOR(@"#916BFE");
    }else
    {
        self.bgView.borderColor=FCOLOR(@"#ffffff");
    }
    
    if (dataModel.kind==0) {
        [self.tipImgView setHidden:YES];
    }else
    {
        [self.tipImgView setHidden:NO];
    }
}

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFit;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}
- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[[UIImageView alloc] initWithImage:IMAGE(@"锁icon")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFill;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}



- (UILabel *)goodsNameLab
{
    if (!_goodsNameLab)
    {
        _goodsNameLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
    }
    return _goodsNameLab;
}
- (UIButton *)priceView
{
    if (!_priceView)
    {
        _priceView=[UIButton buttonWithTitle:@"66666/7天" titleColor:@"#666666" font:PFSCRegular(10)];
        
        [_priceView setImage:IMAGE(@"shop_jinbi") forState:0];
        
        [_priceView setImagePositionWithType:SSImagePositionTypeLeft spacing:3];
        
    }
    return _priceView;
}
- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
        _bgView.backgroundColor=WhiteColor;
    }
    return _bgView;
}
@end
