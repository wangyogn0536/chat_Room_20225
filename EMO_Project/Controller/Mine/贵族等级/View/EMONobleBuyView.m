//
//  EMONobleBuyView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMONobleBuyView.h"

@interface EMONobleBuyView ()

@property (nonatomic, strong) UIView * infoView;

@property (nonatomic, strong) UIImageView * tipImgView;

@property (nonatomic, strong) UIImageView * nobleImgView;
@property (nonatomic, strong) UILabel * nobleTitleLab;
@property (nonatomic, strong) UILabel * nobleTimeLab;
@property (nonatomic, strong) UILabel * noblePriceLab;


@property (nonatomic, strong) UILabel * contentLab;

@property (nonatomic, strong) UIButton * rechargeBtn;

@property (nonatomic, strong) UIButton *submitBtn;


@property (nonatomic, strong) EMONobleModel *model;

@property (nonatomic, strong) NSString *currentCoin;


@end

@implementation EMONobleBuyView



- (instancetype)initWithFrame:(CGRect)frame goodsModel:(nonnull EMONobleModel *)model
{
    self = [super initWithFrame:frame];
    if (self) {
        self.model=model;
        self.touchNoRespod=NO;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#2F302F");

        [self.nobleImgView emo_AFImage:model.icon_url placehoderImage:@" "];
        self.nobleTitleLab.text=model.name;
        
        self.nobleTimeLab.text=model.is_buy?model.end_time:@"";
        
//        self.noblePriceLab.text=model.price;
        self.noblePriceLab.text=model.is_buy?model.renew_price:model.price;

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(239+kSafeBottomSpace);
            make.height.mas_equalTo(239+kSafeBottomSpace);
        }];
        
        UILabel * titleLab =[UILabel labelWithFont:PFSCMedium(16) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        titleLab.text=@"贵族开通";
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.mainView);
            make.height.mas_equalTo(25);
            make.top.mas_equalTo(self.mainView).offset(20);
        }];
        
        UIImageView * closeImgView =[UIImageView new];
        closeImgView.image=IMAGE(@"close");
        closeImgView.userInteractionEnabled=YES;
        closeImgView.contentMode=UIViewContentModeCenter;
        [self.mainView addSubview:closeImgView];
        
        [closeImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.mainView).offset(-5);
            make.centerY.mas_equalTo(titleLab);
            make.size.mas_equalTo(CGSizeMake(30, 30));
        }];
        WS(weakSelf);
        [closeImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf closeView];
        }];
        
        [self.mainView addSubview:self.infoView];
        
        [self.infoView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.height.mas_equalTo(77);
            make.top.mas_equalTo(self.mainView).offset(52);
        }];
        self.infoView.cornerRadius=10;

        [self.infoView addSubview:self.nobleImgView];

        [self.nobleImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.centerY.mas_equalTo(self.infoView);
            make.size.mas_equalTo(SIZE(52, 44));
        }];

        [self.infoView addSubview:self.nobleTitleLab];

        [self.nobleTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.nobleImgView.mas_right).offset(15);
            make.top.mas_equalTo(self.nobleImgView.mas_top);
            make.height.mas_equalTo(20);
        }];
        [self.infoView addSubview:self.nobleTimeLab];

        [self.nobleTimeLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.nobleImgView.mas_right).offset(15);
            make.top.mas_equalTo(self.nobleTitleLab.mas_bottom).offset(5);
            make.height.mas_equalTo(16);
        }];

        
        self.submitBtn = [UIButton creatNormalButton:UIColor.blackColor contentAlig:0 font:PFSCRegular(14) title:@"立即支付"];

        [self.submitBtn addTarget:self action:@selector(creatAction) forControlEvents:UIControlEventTouchUpInside];
        self.submitBtn.yy_radius = 16;
        self.submitBtn.backgroundColor = FCOLOR(@"#F0D39E");
        [self.mainView addSubview:self.submitBtn];
        
        [self.submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.infoView.mas_bottom).offset(25);
            make.right.mas_equalTo(-15);
            make.size.mas_equalTo(SIZE(80, 32));
        }];
        
        [self.mainView addSubview:self.tipImgView];

        [self.tipImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.infoView.mas_bottom).offset(25);
            make.left.mas_equalTo(24);
            make.size.mas_equalTo(SIZE(17, 18));
        }];

        [self.mainView addSubview:self.noblePriceLab];

        [self.noblePriceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.infoView.mas_bottom).offset(25);
            make.left.mas_equalTo(self.tipImgView.mas_right).offset(8);
            make.height.mas_equalTo(18);
        }];

        
        [self.mainView addSubview:self.contentLab];

        [self.contentLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.tipImgView.mas_bottom).offset(8);
            make.left.mas_equalTo(24);
            make.height.mas_equalTo(16);
        }];
        

        [self.mainView addSubview:self.rechargeBtn];

        [self.rechargeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self.contentLab);
            make.left.mas_equalTo(self.contentLab.mas_right).offset(5);
            make.size.mas_equalTo(SIZE(55, 20));
        }];

        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:13];
        
        [self getWalletRequest];
    }
    return self;
}

- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSString * coin = response.data[@"coin"];
            weakSelf.currentCoin=coin;
            weakSelf.contentLab.text = FORMAT(@"金币余额：%@",coin);
            if (!weakSelf.model)
            {

                NSInteger price =weakSelf.model.is_buy?weakSelf.model.renew_price.integerValue:weakSelf.model.price.integerValue;
                if (coin.integerValue<price)
                {
                    [weakSelf.submitBtn setTitle:@"余额不足" forState:0];
                    weakSelf.submitBtn.enabled=NO;
                }else
                {
                    [weakSelf.submitBtn setTitle:@"立即支付" forState:0];
                    weakSelf.submitBtn.enabled=YES;
                }
            }

            [weakSelf layoutIfNeeded];
        }
    }];
    
}
-(void)creatAction
{
    if (self.buyActionBlock) {
        self.buyActionBlock();
    }
    [self closeView];
}

- (UIView *)infoView
{
    if (!_infoView)
    {
        _infoView =[UIView new];
        _infoView.backgroundColor=FCOLOR(@"#373938");
    }
    return _infoView;
}
- (UIImageView *)nobleImgView
{
    if (!_nobleImgView)
    {
        _nobleImgView =[UIImageView new];
        _nobleImgView.contentMode=UIViewContentModeScaleAspectFit;
        _nobleImgView.clipsToBounds=YES;
    }
    return _nobleImgView;
}
- (UILabel *)nobleTitleLab
{
    if (!_nobleTitleLab)
    {
        _nobleTitleLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
    }
    return _nobleTitleLab;
}
- (UILabel *)nobleTimeLab
{
    if (!_nobleTimeLab)
    {
        _nobleTimeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
    }
    return _nobleTimeLab;
}
- (UILabel *)noblePriceLab
{
    if (!_noblePriceLab)
    {
        _noblePriceLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
    }
    return _noblePriceLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _contentLab.text=@"金币余额：0";
    }
    return _contentLab;
}
- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        [_tipImgView setImage:IMAGE(@"shop_jinbi")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFit;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}

- (UIButton *)rechargeBtn
{
    if (!_rechargeBtn)
    {
        _rechargeBtn=[UIButton buttonWithTitle:@"去充值" titleColor:@"#FFFFFF" font:PFSCRegular(12)];
        [_rechargeBtn setImage:IMAGE(@"mine_arrow") forState:0];
        [_rechargeBtn setImagePositionWithType:SSImagePositionTypeRight spacing:5];
        WS(weakSelf);
        [_rechargeBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf closeView];
            if (weakSelf.reracherBlock)
            {
                weakSelf.reracherBlock();
            }
        }];

    }
    return _rechargeBtn;
}


@end
