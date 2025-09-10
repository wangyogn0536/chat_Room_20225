//
//  EMOSuperRounndPanView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/10/18.
//

#import "EMOSuperRounndPanView.h"

#import "EMORoundPanHistoryView.h"
#import "EMORoundPanIntroduceView.h"
#import "EMORoundPanEmperorView.h"
#import "EMORoundPanResultView.h"
#import "EMORoundPanPoolView.h"
#import "EMOSuperRoundResultView.h"
#import "EMOTipResultView.h"

@interface EMOSuperRounndPanView ()<CAAnimationDelegate,YBPopupMenuDelegate>

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * bgImageView;

/** <#statements#>  */

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    totlaPrice;
/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * resultArr;

@property (nonatomic, strong) UIButton   * moreBtn;


@property (nonatomic, assign) BOOL  isStart;

@property (nonatomic, assign) BOOL  isClose;

@end

@implementation EMOSuperRounndPanView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = RGBS(0xffffff, 0.0);
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom);
            make.height.mas_equalTo(502);
        }];
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"myjlbk")];
        imgView.contentMode = 0;
        [self.mainView addSubview:imgView];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.mas_equalTo(0);
        }];

        UIButton *button = [UIButton buttonWithImage:@"myjlmore"];
        [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self.mainView addSubview:button];
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-19);
            make.top.mas_equalTo(96);
            make.size.mas_equalTo(CGSizeMake(37, 30));
        }];

        
        UIImageView *bottomView = [[UIImageView alloc]initWithImage:IMAGE(@"myjljbbk")];
        bottomView.contentMode = 2;
        bottomView.userInteractionEnabled=YES;
        [self.mainView addSubview:bottomView];
        [bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.left.mas_equalTo(0);
//            make.top.mas_equalTo(78);
//            make.size.mas_equalTo(SIZE(130, 45));
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(78);
            make.size.mas_equalTo(SIZE(110, 24));
        }];
        
        UIImageView *priceImg = [UIImageView.alloc initWithImage:IMAGE(@"myjinbi")];
        [bottomView addSubview:priceImg];
         
        UILabel *priceLab = [UILabel labelWithText:@"0" font:PFSCMedium(12) textColor:@"#ffffff" textAlignment:0];
        [bottomView addSubview:priceLab];
        priceLab.textAlignment = NSTextAlignmentCenter;
        _totlaPriceLab = priceLab;

        UIButton *topupBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [topupBtn setImage:IMAGE(@"myjljh") forState:0];
        [topupBtn addTarget:self action:@selector(topupAction) forControlEvents:UIControlEventTouchUpInside];
        [bottomView addSubview:topupBtn];

        [priceImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(16, 16));
            make.left.mas_equalTo(3);
            make.centerY.mas_equalTo(bottomView);
        }];
        
        [topupBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-2);
            make.centerY.mas_equalTo(bottomView);
            make.size.mas_equalTo(SIZE(16, 16));
        }];

        [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(topupBtn.mas_left).offset(3);
            make.centerY.mas_equalTo(topupBtn);
            make.height.mas_equalTo(15);
        }];
        


        NSArray *images = @[@"myjlchou1",@"myjlchou10"];

        for (int i=0; i<2; i++) {
            UIButton *button = [UIButton buttonWithImage:FORMAT(images[i])];
            [button addTarget:self action:@selector(buttonSelectAction:) forControlEvents:UIControlEventTouchUpInside];
            button.tag = i;
            [self.mainView addSubview:button];

            
            UILabel *priceLab = [UILabel labelWithText:@"单次消费" font:PFSCMedium(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
            [button addSubview:priceLab];

            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.bottom.mas_equalTo(self.mainView.mas_bottom).offset(-28);
                if (i==0) {
                    make.right.mas_equalTo(-(KSCREEN_W/2+14));
                    make.size.mas_equalTo(SIZE(130, 36));

                }else{
                    make.left.mas_equalTo(KSCREEN_W/2+14);
                    make.size.mas_equalTo(SIZE(130, 36));
                }
            }];
            
            [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.bottom.mas_equalTo(20);
                make.centerX.mas_equalTo(0);
            }];
            if (i==0) {
                button.selected = YES;
                _priceLab1 = priceLab;
            } else if (i==1){
                _priceLab2 = priceLab;
            }
            UIImageView * iconImg = [[UIImageView alloc] init];
            iconImg.image = [UIImage imageNamed:@"myjinbi"];
            [button addSubview:iconImg];
            [iconImg mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerY.equalTo(priceLab.mas_centerY);
                make.height.width.mas_equalTo(15);
                make.right.equalTo(priceLab.mas_left).offset(-3);
            }];
        }
      
        
        UIButton *moreBtn = [UIButton buttonWithImage:@"myvoiceno"];
        [moreBtn setTitle:@"音效开关" forState:UIControlStateNormal];
        [moreBtn setTitleColor:WhiteColor forState:UIControlStateNormal];

        moreBtn.titleLabel.font=PFSCBold(10);
        [moreBtn setImage:IMAGE(@"myvoices") forState:UIControlStateSelected];
        [moreBtn addTarget:self action:@selector(buttonVoiceAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:moreBtn];
        moreBtn.selected=![EMOAPPTool voiceShow];
        [moreBtn setImagePositionWithType:SSImagePositionTypeBottom spacing:2];

        _moreBtn = moreBtn;

        [moreBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-90);
            make.right.mas_equalTo(-20);
            make.size.mas_equalTo(SIZE(80, 50));
        }];

        //转盘背景
        UIImageView *zpbkimage = [[UIImageView alloc]init];
        zpbkimage.image = IMAGE(@"myjlzp");
        [self.mainView addSubview:zpbkimage];
        zpbkimage.frame = FRAME((KSCREEN_W - 375)/2, 71, 375, 375);
        
        //旋转的父视图
        _bgImageView = [[UIImageView alloc]init];
//        _bgImageView.image = IMAGE(@"myjlzp");
        [self.mainView addSubview:_bgImageView];
        _bgImageView.frame = FRAME((KSCREEN_W - 375)/2 + 7.5, 85, 375, 375);


        //添加GO按钮图片
        UIImageView *btnimage = [[UIImageView alloc]init];
        btnimage.image = IMAGE(@"myjlzp1");
        [self.mainView addSubview:btnimage];

        [btnimage mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(zpbkimage.mas_centerX).offset(7.5);
            make.centerY.mas_equalTo(zpbkimage.mas_centerY).offset(15);;
        }];
        UIImageView *btnimage1 = [[UIImageView alloc]init];
        btnimage1.image = IMAGE(@"myjlzp2");
        [self.mainView addSubview:btnimage1];
        [btnimage1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(btnimage.mas_top);
            make.centerX.mas_equalTo(zpbkimage.mas_centerX).offset(7.5);
        }];
        

        _itemArr = @[].mutableCopy;
        for (int i = 0; i < 12; i ++) {
            
            EMORoundItemView *itemView = [[EMORoundItemView alloc]init];
            itemView.size = SIZE(M_PI * CGRectGetHeight(_bgImageView.frame)/12,CGRectGetHeight(_bgImageView.frame)/2);
            
            itemView.layer.anchorPoint = CGPointMake(0.5, 1.0);
            itemView.center = CGPointMake(CGRectGetHeight(_bgImageView.frame)/2 , CGRectGetHeight(_bgImageView.frame)/2);
            
            itemView.transform = CGAffineTransformMakeRotation(M_PI*2/12 * i);
            
            [_bgImageView addSubview:itemView];

            [_itemArr addObject:itemView];
        }
        self.isClose=NO;

//        [self initView];
        
        [self layoutIfNeeded];
        
        [self requestLotteryInfo];
        
        [self getWalletRequest];
    }
    return self;
}

-(void)buttonVoiceAction
{
    _moreBtn.selected = !_moreBtn.selected;
    [EMOAPPTool setVoiceEffectShow:!_moreBtn.selected];
    [EMOAPPTool.shared endPlayVoice];
}
// 充值
- (void)topupAction{
    
    [self closeView];

    UIViewController *vc = [NSClassFromString(@"EMOMainWalletVC") new];
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    
}


#pragma mark 开始动画
-(void)animationBeginAction{
    if (_moreBtn.selected)
    {
        [EMOAPPTool.shared playAudioWithPath:@"myzhuanpan" type:@".mp3"];
    }
    [_bgImageView.layer removeAllAnimations];

    self.isAnimation=YES;

    //控制概率[0,80)
    NSInteger lotteryPro = 0;
    //设置转圈的圈数
    NSInteger circleNum = 4;
    
    CGFloat circleAngle;
    for (int i=0; i<self.dataArr.count; i++) {
        EMOLotteryModel *model = self.dataArr[i];
        if (model.key_id ==  self.resultModel.key_id) {
            lotteryPro = i;
        }
    }
    
    if (lotteryPro == 0) {
        circleAngle = 0;
    }else if (lotteryPro == 11){
        circleAngle = 30;
    }else if (lotteryPro == 10){
        circleAngle = 60;
    }else if (lotteryPro == 9){
        circleAngle = 90;
    }else if (lotteryPro == 8){
        circleAngle = 120;
    }else if (lotteryPro == 7){
        circleAngle = 150;
    }else if (lotteryPro == 6){
        circleAngle = 180;
    }else if (lotteryPro == 5){
        circleAngle = 210;
    }else if (lotteryPro == 4){
        circleAngle = 240;
    }else if (lotteryPro == 3){
        circleAngle = 270;
    }else if (lotteryPro == 2){
        circleAngle = 300;
    }else if (lotteryPro == 1){
        circleAngle = 330;
    }
    
    CGFloat perAngle = M_PI/180.0;
        
    CABasicAnimation *rotationAnimation = [CABasicAnimation animationWithKeyPath:@"transform.rotation"];
    rotationAnimation.toValue = [NSNumber numberWithFloat:circleAngle * perAngle + 360 * perAngle * circleNum];
    rotationAnimation.duration = 4.0f;
    rotationAnimation.cumulative = YES;
    rotationAnimation.delegate = self;
        //由快变慢
    rotationAnimation.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    rotationAnimation.fillMode=kCAFillModeForwards;
    rotationAnimation.removedOnCompletion = NO;
    [_bgImageView.layer addAnimation:rotationAnimation forKey:@"rotationAnimation"];
    
}

-(void)animationSlowAction{

    //控制概率[0,80)
    NSInteger lotteryPro = 80;
    //设置转圈的圈数
    NSInteger circleNum = 1;
    CGFloat circleAngle;

    for (int i=0; i<self.dataArr.count; i++) {
        EMOLotteryModel *model = self.dataArr[i];
        if (model.key_id ==  self.resultModel.key_id) {
            lotteryPro = i;
        }
    }
    
    if (lotteryPro == 0) {
        circleAngle = 0;
    }else if (lotteryPro == 11){
        circleAngle = 30;
    }else if (lotteryPro == 10){
        circleAngle = 60;
    }else if (lotteryPro == 9){
        circleAngle = 90;
    }else if (lotteryPro == 8){
        circleAngle = 120;
    }else if (lotteryPro == 7){
        circleAngle = 150;
    }else if (lotteryPro == 6){
        circleAngle = 180;
    }else if (lotteryPro == 5){
        circleAngle = 210;
    }else if (lotteryPro == 4){
        circleAngle = 240;
    }else if (lotteryPro == 3){
        circleAngle = 270;
    }else if (lotteryPro == 2){
        circleAngle = 300;
    }else if (lotteryPro == 1){
        circleAngle = 330;
    }
    
    CGFloat perAngle = M_PI/180.0;
        
    CABasicAnimation *slowAnimation = [CABasicAnimation animationWithKeyPath:@"transform.rotation"];
    slowAnimation.toValue = [NSNumber numberWithFloat:circleAngle * perAngle + 360 * perAngle * circleNum];
    slowAnimation.duration = 30.0f;
    slowAnimation.cumulative = YES;
    slowAnimation.delegate = self;
    
    
    //由快变慢
    slowAnimation.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear];
    slowAnimation.fillMode=kCAFillModeForwards;
    slowAnimation.repeatCount=HUGE;
    slowAnimation.removedOnCompletion = YES;
    [_bgImageView.layer addAnimation:slowAnimation forKey:@"rotationSlowAnimation"];
}


#pragma mark 动画结束
- (void)animationDidStop:(CAAnimation *)anim finished:(BOOL)flag{
    
    [_bgImageView.layer removeAllAnimations];

    if (self.isStart)
    {
        self.isStart=NO;
    }else
    {
        if (self.isAnimation)
        {
            self.isAnimation = NO;

            [self resultAction:self.resultArr totlaPrice:self.totlaPrice];
            
        }
        if (!self.isClose) {

            [self animationSlowAction];
        }
    }

    NSLog(@"animationDidStopanimationDidStopanimationDidStop");

}
- (void)closeView
{
    [super closeView];
    self.isClose=YES;
    [_bgImageView.layer removeAllAnimations];
}

- (void)startLotteryRequest:(NSInteger)num again:(BOOL)isAgain
{

    if (self.dataArr.count == 0) {
        HUD(@"配置信息错误");
        return;
    }
    
//    self.isAnimation = !isAgain;
    
    NSDictionary *dict = @{
        @"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),
        @"num":@(num),
        @"notice":@"1",
        @"egg_tag":EMOAPPTool.shared.gameStr
    };
    WS(weakSelf);
    [EMONetWork emo_post:api_egg_start param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){


            weakSelf.resultArr = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"reward_list"]];
            weakSelf.totlaPrice = [response.data[@"total_out_coin"] integerValue];
                                    
            for (EMOLotteryModel *fModel in weakSelf.resultArr) {
                
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomlotteryResult, (@{@"model":fModel,@"gameTitle":KIFISNULL(self.gameTitle)}));

            }
            
            if (weakSelf.resultArr.count > 0) {
                weakSelf.resultModel = weakSelf.resultArr[0];
            }
            if (isAgain)
            {
                [weakSelf resultAction:weakSelf.resultArr totlaPrice:weakSelf.totlaPrice];
            }else
            {
                
                [weakSelf animationBeginAction];
            }

            [weakSelf getWalletRequest];
            
        }else{
            
            weakSelf.isAnimation = NO;
        }
        
    }];
    
}

- (void)requestLotteryInfo{
    WS(weakSelf);
    [EMONetWork emo_get:api_egg_info param:@{@"egg_tag":EMOAPPTool.shared.gameStr} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            weakSelf.dataArr = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"reward_list"]];

            if (weakSelf.dataArr.count >= 12) {

                NSInteger index = weakSelf.dataArr.count - 12;
                
                for (int i = 0; i<index; i++) {
                    [weakSelf.dataArr removeObjectAtIndex:0];
                }

                NSInteger priceCount = [response.data[@"price"] integerValue];

                weakSelf.priceLab1.text = FORMAT(@"%zd",priceCount);
                weakSelf.priceLab2.text = FORMAT(@"%zd",priceCount * 10);
//                weakSelf.priceLab3.text = FORMAT(@"%zd金币/次",priceCount * 30);
                
                
                weakSelf.rule = response.data[@"rule"];
                
                for (int i=0; i<12; i++) {
                    
                    EMOLotteryModel *model = weakSelf.dataArr[i];
                    EMORoundItemView *item = weakSelf.itemArr[i];
                    item.model = model;
                }
                [weakSelf animationSlowAction];

            }else{
                HUD(@"客户端获取配置信息有误");
                return;
            }
            
        }
    }];
}


- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            NSInteger coin = [response.data[@"coin"] integerValue];
            weakSelf.totlaPriceLab.text = IntToString(coin);
            
        }
    }];
    
}




- (void)resultAction:(NSArray *)relustArr totlaPrice:(NSInteger)totlaPrice
{

    EMOSuperRoundResultView *view = [[EMOSuperRoundResultView alloc]initResult:relustArr totlaPrice:totlaPrice];
    [view showInView:EMOCommenMethods.currentVC.view];

    WS(weakSelf);
    view.onceAgainBlock = ^{
        
        [weakSelf startLotteryRequest:weakSelf.count again:YES];
    };
        
    [self tipBigGift:relustArr];

}
-(void)tipBigGift:(NSArray *)array
{
    NSMutableArray * tipArr =[NSMutableArray array];
    for (EMOLotteryModel * model in array) {
        if (model.price>=3000)
        {
            [tipArr addObject:model];
        }
    }
    
    if (!CheckArrayNull(tipArr)) {
        EMOTipResultView * tipView =[[EMOTipResultView alloc]initResult:tipArr];
        [tipView showInView:EMOCommenMethods.currentVC.view];
    }
}

- (void)buttonSelectAction:(UIButton *)sender{
    
    //判断是否正在转
    if (self.isAnimation) {
        return;
    }
        
    [_bgImageView.layer removeAnimationForKey:@"rotationAnimation"];
    [_bgImageView.layer removeAnimationForKey:@"rotationSlowAnimation"];

    if (sender.tag == 0) {
        self.count = 1;
    }else if (sender.tag == 1){
        self.count = 10;
    }else{
        self.count = 30;
    }
    
    self.isStart=YES;

    [self startLotteryRequest:self.count again:NO];

}

- (void)buttonAction:(UIButton *)sender{
    
    [YBPopupMenu showRelyOnView:sender titles:@[@"活动规则",@"奖池礼物",@"手气榜单",@"抽奖记录"] icons:nil menuWidth:80 otherSettings:^(YBPopupMenu *popupMenu) {
        popupMenu.delegate = self;
        popupMenu.font = PFSCMedium(11);
        popupMenu.backColor = FCOLOR(@"#000000");
        popupMenu.textColor = FCOLOR(@"#FFFFFF");
        popupMenu.maxVisibleCount = 4;
        popupMenu.itemHeight = 30;
        
    }];

}

#pragma mark - <YBPopupMenuDelegate>
- (void)ybPopupMenu:(YBPopupMenu *)ybPopupMenu didSelectedAtIndex:(NSInteger)index {
    
    if (index==0)
    {
//        介绍
        EMORoundPanIntroduceView* view = [[EMORoundPanIntroduceView alloc]init];
        view.rule = self.rule;
        [view showInView:EMOCommenMethods.currentVC.view];

    }else if (index==1){
        //奖池礼物
        EMORoundPanPoolView *view = [[EMORoundPanPoolView alloc]init];
        [view showInView:EMOCommenMethods.currentVC.view];

    }else if (index==2){
        //        手气榜
        EMORoundPanEmperorView *view = [[EMORoundPanEmperorView alloc]init];
        [view showInView:EMOCommenMethods.currentVC.view];

    }else if (index==3){
        
        //记录
        EMORoundPanHistoryView *view = [[EMORoundPanHistoryView alloc]init];
        [view showInView:EMOCommenMethods.currentVC.view];

    }
    
}


@end
