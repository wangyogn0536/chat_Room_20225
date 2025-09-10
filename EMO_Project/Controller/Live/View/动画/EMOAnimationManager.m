//
//  EMOAnimationManager.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/8.
//

#import "EMOAnimationManager.h"
#import "EMORoomAnimationView.h"


@interface EMOAnimationManager ()<CAAnimationDelegate>

/* 全服礼物 */
@property(nonatomic, strong) EMORoomAnimationView   * fullanimationView;

/* <#title#> */
@property (nonatomic, strong) UITapGestureRecognizer   * tapGesture;

/* 全服礼物集合 */
@property(nonatomic, strong) NSMutableArray   * fullArr;

/* 是否正在动画中 */
@property(nonatomic, assign) BOOL    isAnimation;

/* model */
@property (nonatomic, strong) EMORoomChatModel   * chatModel;

/* <#title#> */
@property (nonatomic, strong) UIView   * baseView;

/* <#title#> */
@property (nonatomic, strong) UIButton   * viewActionBtn;

@end

@implementation EMOAnimationManager

- (NSMutableArray *)fullArr{
    if (!_fullArr) {
        _fullArr = @[].mutableCopy;
    }
    return _fullArr;
}

- (UIButton *)viewActionBtn{
    if (!_viewActionBtn) {
        _viewActionBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_viewActionBtn addTarget:self action:@selector(animationViewAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _viewActionBtn;
}

- (EMORoomAnimationView *)fullanimationView{
    if (!_fullanimationView) {
        _fullanimationView = [[EMORoomAnimationView alloc]initWithFrame:FRAME(KSCREEN_W, kNavHeight, 375, 50)];
    }
    return _fullanimationView;
}

+ (instancetype)shared
{
    static EMOAnimationManager * instance = nil;
    static dispatch_once_t onceToken ;
    dispatch_once(&onceToken, ^{
        instance = [[EMOAnimationManager alloc] init] ;
    }) ;
    return instance ;
}

- (void)setPathAnimation
{
    CAKeyframeAnimation *rectRunAnimation = [CAKeyframeAnimation animationWithKeyPath:@"position"];
    rectRunAnimation.delegate = self;
    //设定关键帧位置，必须含起始与终止位置
    rectRunAnimation.values = @[[NSValue valueWithCGPoint:self.baseView.center],
                                [NSValue valueWithCGPoint:CGPointMake(KSCREEN_W/2, self.baseView.centerY)],
                                [NSValue valueWithCGPoint:CGPointMake(self.baseView.width/2, self.baseView.centerY)],
                                [NSValue valueWithCGPoint:CGPointMake(-self.baseView.width/2, self.baseView.centerY)],];
    rectRunAnimation.keyTimes = @[@(0),@(0.15),@(0.8),@(1)];
    rectRunAnimation.timingFunctions = @[[CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseInEaseOut],
                                        [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear],
                                        [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionLinear],
                                        [CAMediaTimingFunction functionWithName:kCAMediaTimingFunctionEaseIn]];
    rectRunAnimation.autoreverses = NO;
    rectRunAnimation.calculationMode = kCAAnimationLinear;
    rectRunAnimation.duration = 7.5;
    [self.baseView.layer addAnimation:rectRunAnimation forKey:@"rectRunAnimation"];
}

- (UIView *)baseView{
    
    if (self.chatModel.imType == GIFT) {
        return self.fullanimationView;
    }
    
    return self.fullanimationView;
}


#pragma mark - CAAnimationDelegate
- (void)animationDidStop:(CAAnimation *)anim finished:(BOOL)flag
{
    self.isAnimation = NO;
    self.viewActionBtn.hidden = YES;
    self.viewActionBtn.enabled = YES;
    
    [self.fullanimationView.movingView pauseAnimation];
    
    [self fullServiceGift:nil];
    
    
}

- (void)fullServiceGift:(EMORoomChatModel *)model{

    
    UIViewController *vc = [EMOCommenMethods currentVC];
    if (model) {
        if ([vc isKindOfClass:NSClassFromString(@"EMOLiveViewController")]||[vc isKindOfClass:NSClassFromString(@"EMOHomeController")]||[vc isKindOfClass:NSClassFromString(@"EMOMessagChildViewController")]||[vc isKindOfClass:NSClassFromString(@"EMOMineController")])
        {
            [self.fullArr addObject:model];
        }
    }
    
    
    
    if (self.fullArr.count>0 && !self.isAnimation) {
        
        self.isAnimation = YES;
        
        EMORoomChatModel *chatModel = self.fullArr.firstObject;
        _chatModel = chatModel;
        
        [self setPathAnimation];
        
        [self.fullanimationView bindDataAction:chatModel];

        if ([vc isKindOfClass:NSClassFromString(@"EMOLiveViewController")]||[vc isKindOfClass:NSClassFromString(@"EMOHomeController")]||[vc isKindOfClass:NSClassFromString(@"EMOMessagChildViewController")]||[vc isKindOfClass:NSClassFromString(@"EMOMineController")])
        {
            
            [vc.view addSubview:self.baseView];
            
            self.baseView.hidden = NO;
            self.viewActionBtn.hidden = NO;
            self.viewActionBtn.frame = FRAME(KSCREEN_W/2 + KSCREEN_W/2/2, self.baseView.top, KSCREEN_W/2/2, self.baseView.height);
            
            [EMOCommenMethods.currentVC.view addSubview:self.viewActionBtn];
            
            if (chatModel.imType == FULL_SERVICE_LOTTERY_NOTICE) {
                
                self.viewActionBtn.hidden = YES;
                
            }

        }else{
            self.baseView.hidden = YES;
            self.viewActionBtn.hidden = YES;
        }

        [self.fullArr removeObject:chatModel];

    }
}

- (void)fullServiceRemoveGifts{
    
    [self.fullArr removeAllObjects];
    
}

#pragma mark - 点击
- (void)animationViewAction{
    
    NSInteger room_id = self.chatModel.roomInfo.room_id;
    [EMOLiveManager.shared joinRoomAction:IntToString(room_id) roomName:self.chatModel.roomInfo.room_name pwd:@"" creat:NO];

}




@end
