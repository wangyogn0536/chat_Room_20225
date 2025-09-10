//
//  EMOMineDecorateBoxCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOMineDecorateBoxCell.h"

@interface EMOMineDecorateBoxCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UIImageView * suoImgView;

@property(nonatomic,strong)UIImageView * tipImgView;

@property(nonatomic,strong)UILabel * goodsNameLab;


@end

@implementation EMOMineDecorateBoxCell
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
    .topSpaceToView(self.bgView, 18)
    .centerXEqualToView(self.bgView)
    .widthIs(68)
    .heightIs(61);
    
    [self.iconImgView addSubview:self.suoImgView];

    self.suoImgView.sd_resetLayout
    .leftSpaceToView(self.iconImgView, 9)
    .topSpaceToView(self.iconImgView, 9)
    .widthIs(10)
    .heightIs(12);
    [self.suoImgView setHidden:YES];

    [self.bgView addSubview:self.tipImgView];

    self.tipImgView.sd_resetLayout
    .topSpaceToView(self.bgView, 4)
    .rightSpaceToView(self.bgView, 4)
    .widthIs(15)
    .heightIs(15);

    [self.bgView addSubview:self.goodsNameLab];
    self.goodsNameLab.sd_resetLayout
    .leftSpaceToView(self.bgView, 5)
    .rightSpaceToView(self.bgView, 5)
    .bottomSpaceToView(self.bgView, 10)
    .heightIs(20);
}
- (void)setDataModel:(EMODecorateModel *)dataModel
{
    _dataModel=dataModel;
    
    [self.iconImgView emo_AFImage:dataModel.static_url placehoderImage:@" "];

    self.goodsNameLab.text=dataModel.name;
    
    self.tipImgView.hidden=!dataModel.is_use;
    
    if (dataModel.kind==0) {
        [self.suoImgView setHidden:YES];
    }else
    {
        [self.suoImgView setHidden:NO];
    }

    if (self.selectIndex)
    {
        self.bgView.borderColor=FCOLOR(@"#916BFE");
    }else
    {
        self.bgView.borderColor=FCOLOR(@"#ffffff");
    }
}

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}

- (UIImageView *)suoImgView
{
    if (!_suoImgView)
    {
        _suoImgView =[[UIImageView alloc] initWithImage:IMAGE(@"锁icon")];
        _suoImgView.contentMode=UIViewContentModeScaleAspectFill;
        _suoImgView.clipsToBounds=YES;
    }
    return _suoImgView;
}

- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[[UIImageView alloc]initWithImage:IMAGE(@"shop_user")];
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
