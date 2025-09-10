//
//  EMOSuperRoundView.m
//  iOS_Project
//
//  Created by 张维 on 2021/11/24.
//

#import "EMOSuperRoundView.h"
#import "EMOSuperRoundView+SuperRoundView.h"

#import "EMOSuperRoundHistoryView.h"
#import "EMOSuperRoundIntroduceView.h"
#import "EMOSuperRoundEmperorView.h"
#import "EMOSuperRoundResultView.h"
#import "EMOSuperRoundPoolView.h"

@interface EMOSuperRoundView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * bgImageView;

/** <#statements#>  */
@property (nonatomic, assign) CGFloat    circleAngle;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    totlaPrice;
 
/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * resultArr;

@end


@implementation EMOSuperRoundView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        
        self.backgroundColor = RGBS(0xffffff, 0.01);
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(505 + kTabBottomHeight);
            make.height.mas_equalTo(505 + kTabBottomHeight);
        }];
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_chou_super_7")];
        imgView.contentMode = 0;
        [self.mainView addSubview:imgView];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.mas_equalTo(0);
        }];
        

        NSArray *imageArr = @[@"EMO_chou_super_11",@"EMO_chou_super_10",@"EMO_chou_super_21",@"EMO_chou_super_9"];
        for (int i=0; i<4; i++) {
            UIButton *button = [UIButton buttonWithImage:imageArr[i]];
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            button.tag = i;
            [self.mainView addSubview:button];
            
            if (i == 0) {
                
                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.left.mas_equalTo(10);
                    make.top.mas_equalTo(70);
                }];
                
            }else if (i==1){

                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.right.mas_equalTo(-10);
                    make.top.mas_equalTo(70);
                }];

            }else if (i==2){

                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.left.mas_equalTo(10);
                    make.top.mas_equalTo(117);
                }];

            }else{

                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.right.mas_equalTo(-10);
                    make.top.mas_equalTo(117);
                }];

            }


        }


        NSArray *images = @[@"EMO_chou_super_1",@"EMO_chou_super_2",@"EMO_chou_super_3"];
        NSArray *imageSelect = @[@"EMO_chou_super_4",@"EMO_chou_super_5",@"EMO_chou_super_6"];

        for (int i=0; i<3; i++) {
            UIButton *button = [UIButton buttonWithImage:FORMAT(images[i])];
            [button setImage:IMAGE(FORMAT(imageSelect[i])) forState:UIControlStateHighlighted];
            [button addTarget:self action:@selector(buttonSelectAction:) forControlEvents:UIControlEventTouchUpInside];
            button.contentVerticalAlignment = UIControlContentVerticalAlignmentBottom;
            button.tag = i;
            [self.mainView addSubview:button];

            
            UILabel *priceLab = [UILabel labelWithText:@"单次消费" font:PFSCMedium(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
            [button addSubview:priceLab];
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.size.mas_equalTo(SIZE(100, 40));
                make.bottom.mas_equalTo(-16-kTabBottomHeight);
                if (i==0) {
                    make.left.mas_equalTo(20);
                }else if (i==1){
                    make.centerX.mas_equalTo(0);
                } else{
                    make.right.mas_equalTo(-20);
                }
            }];
            
            [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.bottom.mas_equalTo(-3);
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

        }
        
        UIView *view = UIView.new;
        [self.mainView addSubview:view];
        
        UIImageView *priceImg = [UIImageView.alloc initWithImage:IMAGE(@"EMO_ diamond_img_1")];
        [view addSubview:priceImg];
         
        UILabel *priceLab = [UILabel labelWithText:@"0" font:PFSCMedium(12) textColor:@"#ffffff" textAlignment:0];
        [view addSubview:priceLab];
        _totlaPriceLab = priceLab;
        
        UIButton *topupBtn = [UIButton creatNormalButton:FCOLOR(@"#FDC43C") contentAlig:0 font:PFSCRegular(10) title:@"充值"];
        [topupBtn setImage:IMAGE(@"EMO_room_img_68") forState:0];
        [topupBtn addTarget:self action:@selector(topupAction) forControlEvents:UIControlEventTouchUpInside];
        [view addSubview:topupBtn];
        [topupBtn layoutButtonWithEdgeInsetsStyle:MKButtonEdgeInsetsStyleRight imageTitleSpace:5];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.bottom.mas_equalTo(-kTabBottomHeight - 60);
        }];
        
        [priceImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(16, 16));
            make.left.top.bottom.mas_equalTo(0);
        }];
        
        [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(priceImg.mas_right).offset(3);
            make.top.bottom.mas_equalTo(0);
            make.right.mas_equalTo(-30);
        }];
        
        [topupBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.right.bottom.mas_equalTo(0);
            make.width.mas_equalTo(30);
        }];
        
        
        [self initView];
        
        [self layoutIfNeeded];
        
        [self requestLotteryInfo];
        
        [self getWalletRequest];
    }
    return self;
}

-(void)initView{
    
    //转盘背景
    _bgImageView = [[UIImageView alloc]init];
    _bgImageView.image = IMAGE(@"EMO_chou_super_8");
    [self.mainView addSubview:_bgImageView];
    _bgImageView.frame = FRAME((KSCREEN_W - 308)/2, 100, 308, 308);
    
    //添加GO按钮图片
    UIImageView *btnimage = [[UIImageView alloc]init];
    btnimage.image = IMAGE(@"EMO_chou_super_12");
    [self.mainView addSubview:btnimage];

    [btnimage mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(_bgImageView.mas_centerX);
        make.centerY.mas_equalTo(_bgImageView.mas_centerY);
    }];
    
    _itemArr = @[].mutableCopy;
    for (int i = 0; i < 8; i ++) {
        
        EMORoundItemView *itemView = [[EMORoundItemView alloc]init];
        itemView.size = SIZE(M_PI * CGRectGetHeight(_bgImageView.frame)/8,CGRectGetHeight(_bgImageView.frame)/2);
        
        itemView.layer.anchorPoint = CGPointMake(0.5, 1.0);
        itemView.center = CGPointMake(CGRectGetHeight(_bgImageView.frame)/2, CGRectGetHeight(_bgImageView.frame)/2);
        itemView.transform = CGAffineTransformMakeRotation(M_PI*2/8 * i);
        
        [_bgImageView addSubview:itemView];

        [_itemArr addObject:itemView];
    }
    
}

// 充值
- (void)topupAction{
    
    [self closeView];

    UIViewController *vc = [NSClassFromString(@"EMOMainWalletVC") new];
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    
}

#pragma mark 开始动画
-(void)animationBeginAction{
    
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
    
    self.isAnimation = NO;

    [self resultAction:self.resultArr totlaPrice:self.totlaPrice];

}

- (void)startLotteryRequest:(NSInteger)num{

    if (self.dataArr.count == 0) {
        HUD(@"配置信息错误");
        return;
    }
    
    self.isAnimation = YES;
    
    NSDictionary *dict = @{
        @"room_id":@(EMOLiveManager.shared.channel_id),
        @"num":@(num),
        @"notice":@"1",
        @"egg_tag":EMOAPPTool.shared.gameStr
    };
    
    [EMONetWork emo_post:api_egg_start param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {


            self.resultArr = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"reward_list"]];
            self.totlaPrice = [response.data[@"total_out_coin"] integerValue];
                                    
            for (EMOLotteryModel *fModel in self.resultArr) {
                
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomlotteryResult, @{@"model":fModel});

            }
            
            if (self.resultArr.count > 0) {
                self.resultModel = self.resultArr[0];
            }
            
            [self animationBeginAction];

            [self getWalletRequest];
            
        }else{
            
            self.isAnimation = NO;
        }
        
    }];
    
}


- (void)resultAction:(NSArray *)relustArr totlaPrice:(NSInteger)totlaPrice{
        
    EMOSuperRoundResultView *view = [[EMOSuperRoundResultView alloc]initResult:relustArr totlaPrice:totlaPrice];
    [view showInView:EMOCommenMethods.currentVC.view];

    WeakSelf
    view.onceAgainBlock = ^{
        
        [weakSelf startLotteryRequest:self.count];

    };
        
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
        self.count = 100;
    }
    
    [self startLotteryRequest:self.count];

}

- (void)buttonAction:(UIButton *)sender{
    
    if (sender.tag == 0) { // 介绍

        EMOSuperRoundIntroduceView* view = [[EMOSuperRoundIntroduceView alloc]init];
        view.rule = self.rule;
        [view showInView:EMOCommenMethods.currentVC.view];
        
    }else if (sender.tag == 1){//
        
        EMOSuperRoundEmperorView *view = [[EMOSuperRoundEmperorView alloc]init];
        [view showInView:EMOCommenMethods.currentVC.view];
        
    }else if (sender.tag == 2){

        EMOSuperRoundPoolView *view = [[EMOSuperRoundPoolView alloc]init];
        [view showInView:EMOCommenMethods.currentVC.view];
        
    }else{
        
        EMOSuperRoundHistoryView *view = [[EMOSuperRoundHistoryView alloc]init];
        [view showInView:EMOCommenMethods.currentVC.view];
        
    }
    
}
@end
