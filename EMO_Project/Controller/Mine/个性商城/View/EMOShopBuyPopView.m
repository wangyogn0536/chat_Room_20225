//
//  EMOShopBuyPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOShopBuyPopView.h"

#import "EMOShopSinglePriceView.h"


@interface EMOShopBuyPopView ()

@property (nonatomic, strong) UIScrollView * scrollView;

@property (nonatomic, strong) UIImageView * tipImgView;

@property (nonatomic, strong) UILabel * contentLab;

@property (nonatomic, strong) UIButton * rechargeBtn;

@property (nonatomic, strong) UIButton *submitBtn;

@property (nonatomic, assign) NSInteger selectIndex;

@property (nonatomic, assign) NSInteger currentCoin;

@property (nonatomic, strong) EMODecorateModel *model;

@end

@implementation EMOShopBuyPopView



- (instancetype)initWithFrame:(CGRect)frame goodsModel:(EMODecorateModel *)goodsModel
{
    self = [super initWithFrame:frame];
    if (self) {
        self.model=goodsModel;
        self.touchNoRespod=YES;
        self.selectIndex=0;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(279);
            make.height.mas_equalTo(279);
        }];
        
        UILabel * titleLab =[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
        titleLab.text=goodsModel.name;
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
            make.left.mas_equalTo(self.mainView).offset(10);
            make.centerY.mas_equalTo(titleLab);
            make.size.mas_equalTo(CGSizeMake(30, 30));
        }];
        WS(weakSelf);
        [closeImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf closeView];
        }];
        
        UIImageView * stateView =[UIImageView new];
        stateView.image=IMAGE(@"shop_state");
        stateView.userInteractionEnabled=YES;
        stateView.contentMode=UIViewContentModeCenter;
        [self.mainView addSubview:stateView];
        
        [stateView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.mainView).offset(-10);
            make.centerY.mas_equalTo(titleLab);
            make.size.mas_equalTo(CGSizeMake(30, 30));
        }];
        [stateView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (!KStringIsNull(weakSelf.contentStr)) {
                [weakSelf closeView];
                HUD(weakSelf.contentStr);

            }

//            [EMOAPPTool toWebController:@"装扮说明" url:weakSelf.contentStr navi:YES];
        }];

        self.submitBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(14) title:@"购买"];

        [self.submitBtn addTarget:self action:@selector(creatAction) forControlEvents:UIControlEventTouchUpInside];
        self.submitBtn.yy_radius = 22;
        self.submitBtn.backgroundColor = FCOLOR(@"#916BFE");
        [self.mainView addSubview:self.submitBtn];
        
        [self.submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(self.mainView.mas_bottom).offset(-kTabBottomHeight);
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.height.mas_equalTo(44);
        }];
        
        [self.mainView addSubview:self.scrollView];

        [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.top.mas_equalTo(titleLab.mas_bottom).offset(20);
            make.height.mas_equalTo(80);
        }];
        if (!CheckArrayNull(goodsModel.price))
        {
            [self creatPirceView:goodsModel.price];
        }
        
        [self.mainView addSubview:self.contentLab];

        [self.contentLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.scrollView);
            make.bottom.mas_equalTo(self.submitBtn.mas_top).offset(-15);
            make.height.mas_equalTo(16);
        }];
        
        [self.mainView addSubview:self.tipImgView];

        [self.tipImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self.contentLab);
            make.right.mas_equalTo(self.contentLab.mas_left).offset(-5);
            make.height.mas_equalTo(SIZE(17, 18));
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

-(void)creatAction
{
    EMODecoratePriceModel * priceM =self.model.price[self.selectIndex];

    if ([self.submitBtn.titleLabel.text isEqualToString:@"立即购买"])
    {
        if (self.buyActionBlock) {
            self.buyActionBlock(priceM);
        }
    }else
    {
        if (self.reracherBlock)
        {
            self.reracherBlock();
        }
    }
    [self closeView];
}
- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSString * coin = response.data[@"coin"];
            weakSelf.currentCoin=coin.integerValue;
            weakSelf.contentLab.text = FORMAT(@"金币余额：%@",coin);
            if (!CheckArrayNull(weakSelf.model.price))
            {
                EMODecoratePriceModel * priceM =weakSelf.model.price[weakSelf.selectIndex];
                
                if (coin.integerValue<priceM.price)
                {
                    [weakSelf.submitBtn setTitle:@"余额不足" forState:0];

                }else
                {
                    [weakSelf.submitBtn setTitle:@"立即购买" forState:0];
                }
            }

            [weakSelf layoutIfNeeded];
        }
    }];
    
}

-(void)creatPirceView:(NSArray *)priceArr
{
    for (UIView * view in self.scrollView.subviews)
    {
        [view removeFromSuperview];
    }
    WS(weakSelf);
    EMOShopSinglePriceView * tempView;
    for (int a=0; a<priceArr.count; a++)
    {
        EMODecoratePriceModel * model =priceArr[a];
        EMOShopSinglePriceView * priceView =[EMOShopSinglePriceView new];
        priceView.titleLab.text=FORMAT(@"%ld天",model.time);
        priceView.subTitleLab.text=FORMAT(@"%ld金币",model.price);
        priceView.tag=100+a;
        if (a==self.selectIndex)
        {
            priceView.isSelect=YES;
        }else
        {
            priceView.isSelect=NO;
        }
        
        [self.scrollView addSubview:priceView];
        [priceView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            for (UIView * view in weakSelf.scrollView.subviews)
            {
                if ([view isMemberOfClass:[EMOShopSinglePriceView class]])
                {
                    EMOShopSinglePriceView * chooseView =(EMOShopSinglePriceView *)view;
                    chooseView.isSelect=NO;

                    if (chooseView.tag==gesture.view.tag)
                    {
                        weakSelf.selectIndex=gesture.view.tag-100;
                        chooseView.isSelect=YES;
                    }
                }
            }
            
            EMODecoratePriceModel * priceM =weakSelf.model.price[weakSelf.selectIndex];
            
            if (weakSelf.currentCoin<priceM.price)
            {
                [weakSelf.submitBtn setTitle:@"余额不足" forState:0];
                weakSelf.submitBtn.enabled=NO;
            }else
            {
                [weakSelf.submitBtn setTitle:@"立即购买" forState:0];
                weakSelf.submitBtn.enabled=YES;
            }
            
        }];
        
        if (tempView)
        {
            priceView.sd_layout
            .leftSpaceToView(tempView, 13)
            .centerYEqualToView(self.scrollView)
            .widthIs(106)
            .heightIs(80);
        }else
        {
            priceView.sd_layout
            .leftSpaceToView(self.scrollView, 0)
            .centerYEqualToView(self.scrollView)
            .widthIs(106)
            .heightIs(80);
        }
        tempView=priceView;
    }
    [self.scrollView setupAutoContentSizeWithRightView:tempView rightMargin:0];

}
- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
    }
    return _scrollView;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#000000" textAlignment:NSTextAlignmentCenter];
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
        _rechargeBtn=[UIButton buttonWithTitle:@"去充值" titleColor:@"#916BFE" font:PFSCRegular(12)];
        [_rechargeBtn setImage:IMAGE(@"shop_arrow") forState:0];
        [_rechargeBtn setImagePositionWithType:SSImagePositionTypeRight spacing:5];
        WS(weakSelf);
        [_rechargeBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.reracherBlock)
            {
                weakSelf.reracherBlock();
            }
            [weakSelf closeView];
        }];

    }
    return _rechargeBtn;
}

@end
