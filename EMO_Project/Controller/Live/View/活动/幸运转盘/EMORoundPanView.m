//
//  EMORoundPanView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMORoundPanView.h"
#import "EMORoundPanView+RoundPanView.h"

#import "EMORoundPanHistoryView.h"
#import "EMORoundPanIntroduceView.h"
#import "EMORoundPanEmperorView.h"
#import "EMORoundPanResultView.h"
#import "EMORoundPanPoolView.h"
#import "EMOTipResultView.h"

@interface EMORoundPanView ()<YBPopupMenuDelegate>

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * bgImageView;

/** <#statements#>  */
@property (nonatomic, assign) CGFloat    circleAngle;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    totlaPrice;
/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * resultArr;

@property (nonatomic, strong) UIButton   * moreBtn;

@end

@implementation EMORoundPanView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        
        self.backgroundColor = RGBS(0xffffff, 0.0);
        
        if ([EMOAPPTool.shared.gameStr isEqualToString:@"plp"])
        {
            [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.right.equalTo(self);
                make.bottom.equalTo(self.mas_bottom).offset(638);
                make.height.mas_equalTo(638);
            }];
            
            UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mycbbk")];
            imgView.contentMode = UIViewContentModeScaleAspectFill;
            [self.mainView addSubview:imgView];
            
            [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.left.right.mas_equalTo(0);
            }];
            UIButton *button = [UIButton buttonWithImage:@"mycbmore"];
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [self.mainView addSubview:button];
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.right.mas_equalTo(-20);
                make.top.mas_equalTo(160);
            }];
            
            UIImageView *bottomView = [[UIImageView alloc]initWithImage:IMAGE(@"mycbjbbk")];
            bottomView.contentMode = 2;
            bottomView.userInteractionEnabled=YES;
            [self.mainView addSubview:bottomView];
            [bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(10);
                make.top.mas_equalTo(153);
                make.size.mas_equalTo(SIZE(110, 24));
            }];
            
            
            UIImageView *priceImg = [UIImageView.alloc initWithImage:IMAGE(@"myjinbi")];
            [bottomView addSubview:priceImg];
             
            UILabel *priceLab = [UILabel labelWithText:@"0" font:PFSCBold(12) textColor:@"#82FBFF" textAlignment:0];
            [bottomView addSubview:priceLab];
            _totlaPriceLab = priceLab;
            
            UIButton *topupBtn = [UIButton buttonWithType:UIButtonTypeCustom];
            [topupBtn setImage:IMAGE(@"mycbjh") forState:0];
            [topupBtn addTarget:self action:@selector(topupAction) forControlEvents:UIControlEventTouchUpInside];
            [bottomView addSubview:topupBtn];

            [priceImg mas_makeConstraints:^(MASConstraintMaker *make) {
                make.size.mas_equalTo(SIZE(16, 16));
                make.left.mas_equalTo(3);
                make.centerY.mas_equalTo(bottomView);
            }];
            
            [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(priceImg.mas_right).offset(3);
                make.centerY.mas_equalTo(priceImg);
                make.height.mas_equalTo(15);
            }];
            
            [topupBtn mas_makeConstraints:^(MASConstraintMaker *make) {
                make.right.mas_equalTo(-3);
                make.centerY.mas_equalTo(bottomView);
                make.size.mas_equalTo(SIZE(16, 16));
            }];


            NSArray *images = @[@"mycbchou1",@"mycbchou10",@"mycbchou100"];

            CGFloat secondWidth =95;
            for (int i=0; i<3; i++) {
                UIButton *button = [UIButton buttonWithImage:FORMAT(images[i])];
                [button addTarget:self action:@selector(buttonSelectAction:) forControlEvents:UIControlEventTouchUpInside];
                button.tag = i;
                [self.mainView addSubview:button];
                
                UILabel *priceLab = [UILabel labelWithText:@"单次消费" font:PFSCMedium(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
                [button addSubview:priceLab];

                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.bottom.mas_equalTo(self.mainView.mas_bottom).offset(-44);
                    if (i==0) {
                        make.left.mas_equalTo(6);
                        make.size.mas_equalTo(SIZE(secondWidth, 36));

                    }else if (i==1){
                        make.centerX.mas_equalTo(0);
                        make.size.mas_equalTo(SIZE(95, 36));
                    } else{
                        make.right.mas_equalTo(-6);
                        make.size.mas_equalTo(SIZE(secondWidth, 36));
                    }
                }];
                [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.bottom.mas_equalTo(-40);
                    make.centerX.mas_equalTo(0);
                }];
                if (i==0) {
                    button.selected = YES;
                    _priceLab1 = priceLab;
                } else if (i==1){
                    _priceLab2 = priceLab;
                }else{
                    _priceLab3 = priceLab;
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
        }else
        {
            [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.right.equalTo(self);
                make.bottom.equalTo(self.mas_bottom).offset(512);
                make.height.mas_equalTo(512);
            }];
            
            UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"myxypbk")];
            imgView.contentMode = UIViewContentModeScaleAspectFill;
            [self.mainView addSubview:imgView];
            
            [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.left.right.mas_equalTo(0);
            }];
            
            UIButton *button = [UIButton buttonWithImage:@"myxypmore"];
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [self.mainView addSubview:button];
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.right.mas_equalTo(-20);
                make.top.mas_equalTo(75);
            }];

            
            UIImageView *bottomView = [[UIImageView alloc]initWithImage:IMAGE(@"mycbjbbk")];
            bottomView.contentMode = 2;
            bottomView.userInteractionEnabled=YES;
            [self.mainView addSubview:bottomView];
            [bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(12);
                make.top.mas_equalTo(76);
                make.size.mas_equalTo(SIZE(110, 22));

            }];
            
            UIImageView *priceImg = [UIImageView.alloc initWithImage:IMAGE(@"myjinbi")];
            [bottomView addSubview:priceImg];
             
            UILabel *priceLab = [UILabel labelWithText:@"0" font:PFSCBold(12) textColor:@"#ffffff" textAlignment:0];
            [bottomView addSubview:priceLab];
            _totlaPriceLab = priceLab;
            
            UIButton *topupBtn = [UIButton buttonWithType:UIButtonTypeCustom];
            [topupBtn setImage:IMAGE(@"mycbjh") forState:0];
            [topupBtn addTarget:self action:@selector(topupAction) forControlEvents:UIControlEventTouchUpInside];
            [bottomView addSubview:topupBtn];

            [priceImg mas_makeConstraints:^(MASConstraintMaker *make) {
                make.size.mas_equalTo(SIZE(16, 16));
                make.left.mas_equalTo(5);
                make.centerY.mas_equalTo(bottomView);
            }];
            
            [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(priceImg.mas_right).offset(3);
                make.centerY.mas_equalTo(priceImg);
                make.height.mas_equalTo(15);
            }];
            
            [topupBtn mas_makeConstraints:^(MASConstraintMaker *make) {
                make.right.mas_equalTo(-5);
                make.centerY.mas_equalTo(bottomView);
                make.size.mas_equalTo(SIZE(16, 16));
            }];


            NSArray *images = @[@"myxypchou1",@"myxypchou10",@"myxypchou100"];

            CGFloat secondWidth =(KSCREEN_W-129-16-12)/2;
            for (int i=0; i<images.count; i++) {
                UIButton *button = [UIButton buttonWithImage:FORMAT(images[i])];
                [button addTarget:self action:@selector(buttonSelectAction:) forControlEvents:UIControlEventTouchUpInside];
                button.tag = i;
                [self.mainView addSubview:button];
                UILabel *priceLab = [UILabel labelWithText:@"" font:PFSCMedium(10) textColor:@"#FFB940" textAlignment:NSTextAlignmentCenter];
                [button addSubview:priceLab];

                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.bottom.mas_equalTo(self.mainView.mas_bottom).offset(-59);
                    if (i==0) {
                        make.left.mas_equalTo(6);
                        make.size.mas_equalTo(SIZE(secondWidth, 36));

                    }else if (i==1){
                        make.centerX.mas_equalTo(0);
                        make.size.mas_equalTo(SIZE(95, 36));
                    } else{
                        make.right.mas_equalTo(-6);
                        make.size.mas_equalTo(SIZE(secondWidth, 36));
                    }
                }];
                [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.bottom.mas_equalTo(15);
                    make.centerX.mas_equalTo(0);
                }];
                if (i==0) {
                    button.selected = YES;
                    _priceLab1 = priceLab;
                } else if (i==1){
                    _priceLab2 = priceLab;
                }else{
                    _priceLab3 = priceLab;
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

        }
        UIButton *moreBtn = [UIButton buttonWithImage:@"myvoiceno"];
        [moreBtn setTitle:@"音效开关" forState:UIControlStateNormal];
        [moreBtn setTitleColor:FCOLOR(@"#55D5FA") forState:UIControlStateNormal];

        moreBtn.titleLabel.font=PFSCBold(10);
        [moreBtn setImage:IMAGE(@"myvoices") forState:UIControlStateSelected];
        [moreBtn addTarget:self action:@selector(buttonVoiceAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:moreBtn];
        moreBtn.selected=![EMOAPPTool voiceShow];
        [moreBtn setImagePositionWithType:SSImagePositionTypeBottom spacing:2];

        _moreBtn = moreBtn;

        [moreBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-120);
            make.right.mas_equalTo(-20);
            make.size.mas_equalTo(SIZE(80, 50));
        }];

     
        
        
        [self initView];
        
        [self layoutIfNeeded];
        
        [self requestLotteryInfo];
        
        [self getWalletRequest];
    }
    return self;
}

-(void)initView{
    
    if ([EMOAPPTool.shared.gameStr isEqualToString:@"plp"])
    {
        //转盘背景
//        _bgImageView = [[UIImageView alloc]init];
//        _bgImageView.image = IMAGE(@"mycbcb");
//        [self.mainView addSubview:_bgImageView];
//        _bgImageView.frame = FRAME((KSCREEN_W - 307)/2, 166, 307, 423);
//        //简单来说实现一个图片简单的上下滑动
//        [self valueKeyframeAni];
    }else
    {
        SVGAPlayer *player = [[SVGAPlayer alloc]init];
        player.userInteractionEnabled = NO;
        player.loops = 0;
        player.contentMode = 2;
        player.clearsAfterStop = NO;
        [self.mainView addSubview:player];

        player.frame = FRAME(0, 100, KSCREEN_W, 200);
        
        [[SVGAParser new] parseWithNamed:@"haidiqiyu" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {

                player.videoItem = videoItem;
                [player startAnimation];
            }
        } failureBlock:^(NSError * _Nonnull error) { }];

    }
    
}
-(void)buttonVoiceAction
{
    _moreBtn.selected = !_moreBtn.selected;
    [EMOAPPTool setVoiceEffectShow:!_moreBtn.selected];
    [EMOAPPTool.shared endPlayVoice];
}

- (void)valueKeyframeAni {
    CAKeyframeAnimation * ani = [CAKeyframeAnimation animationWithKeyPath:@"position"];
    ani.duration = 3.0;
    ani.removedOnCompletion = NO;
    ani.fillMode = kCAFillModeForwards;
    ani.repeatCount=HUGE;

    ani.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear];
    CGPoint  center =_bgImageView.center;
    NSValue * value1 = [NSValue valueWithCGPoint:CGPointMake(center.x, center.y)];
    NSValue *value2=[NSValue valueWithCGPoint:CGPointMake(center.x, center.y-10)];
    NSValue *value3=[NSValue valueWithCGPoint:CGPointMake(center.x, center.y+10)];
    NSValue *value6=[NSValue valueWithCGPoint:CGPointMake(center.x, center.y)];
    ani.values = @[value1,value2,value3,value6];
    [_bgImageView.layer addAnimation:ani forKey:@"PostionKeyframeValueAni"];
}
// 充值
- (void)topupAction{
    
    [self closeView];

    UIViewController *vc = [NSClassFromString(@"EMOMainWalletVC") new];
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    
}

#pragma mark 开始动画
-(void)animationBeginAction{
    
    [_bgImageView.layer removeAllAnimations];

    //控制概率[0,80)
    NSInteger lotteryPro = 0;
    //设置转圈的圈数
    NSInteger circleNum = 3;
    
    for (int i=0; i<self.dataArr.count; i++) {
        EMOLotteryModel *model = self.dataArr[i];
        if (model.key_id ==  self.resultModel.key_id) {
            lotteryPro = i;
        }
    }
    
    if (lotteryPro == 0) {
        _circleAngle = 0;
    }else if (lotteryPro == 7){
        _circleAngle = 45;
    }else if (lotteryPro == 6){
        _circleAngle = 90;
    }else if (lotteryPro == 5){
        _circleAngle = 135;
    }else if (lotteryPro == 4){
        _circleAngle = 180;
    }else if (lotteryPro == 3){
        _circleAngle = 225;
    }else if (lotteryPro == 2){
        _circleAngle = 270;
    }else if (lotteryPro == 1){
        _circleAngle = 315;
    }
    
    CGFloat perAngle = M_PI/180.0;
        
    CABasicAnimation *rotationAnimation = [CABasicAnimation animationWithKeyPath:@"transform.rotation"];
    rotationAnimation.toValue = [NSNumber numberWithFloat:_circleAngle * perAngle + 360 * perAngle * circleNum];
    rotationAnimation.duration = 0.8f;
    rotationAnimation.cumulative = YES;
    rotationAnimation.delegate = self;
    
    
    //由快变慢
    rotationAnimation.timingFunction = [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseOut];
    rotationAnimation.fillMode=kCAFillModeForwards;
    rotationAnimation.removedOnCompletion = NO;
    [_bgImageView.layer addAnimation:rotationAnimation forKey:@"rotationAnimation"];
    
}


#pragma mark 动画结束
- (void)animationDidStop:(CAAnimation *)anim finished:(BOOL)flag{
    
//    self.isAnimation = NO;
//
//    [self resultAction:self.resultArr totlaPrice:self.totlaPrice];

}
- (void)closeView
{
    [super closeView];
    [_bgImageView.layer removeAllAnimations];
}

- (void)startLotteryRequest:(NSInteger)num{

    if (self.dataArr.count == 0) {
        HUD(@"配置信息错误");
        return;
    }
    
    self.isAnimation = YES;
    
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
            
//            [weakSelf animationBeginAction];

            [weakSelf resultAction:weakSelf.resultArr totlaPrice:weakSelf.totlaPrice ];

            [weakSelf getWalletRequest];
            
        }else{
            weakSelf.isAnimation = NO;
        }
    }];
}

- (void)resultAction:(NSArray *)relustArr totlaPrice:(NSInteger)totlaPrice{
        
    if (_moreBtn.selected)
    {
        if ([EMOAPPTool.shared.gameStr isEqualToString:@"lymn"]||  [EMOAPPTool.shared.gameStr isEqualToString:@"lybh"])
            {
            [EMOAPPTool.shared playAudioWithPath:@"heziyinxiao" type:@".mp3"];

        }else
            {
            [EMOAPPTool.shared playAudioWithPath:@"sanguoyinxao" type:@".mp3"];
        }
    }


    EMORoundPanResultView *view = [[EMORoundPanResultView alloc]initResult:relustArr totlaPrice:totlaPrice];
    [view showInView:EMOCommenMethods.currentVC.view];

    WeakSelf
    
    view.closeBlock = ^{
        
        weakSelf.isAnimation = NO;
    };

    view.onceAgainBlock = ^{
        
        [weakSelf startLotteryRequest:weakSelf.count];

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
        
    if (sender.tag == 0) {
        self.count = 1;
    }else if (sender.tag == 1){
        self.count = 10;
    }else{
        if ([EMOAPPTool.shared.gameStr isEqualToString:@"lymj"])
        {
            self.count = 30;
        }else
        {
            self.count = 100;
        }
    }
    
    [self startLotteryRequest:self.count];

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
