//
//  EMOLiveViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOLiveViewController.h"


@interface EMOLiveViewController ()<SVGAPlayerDelegate,RCVoiceRoomDelegate>

/** <#statements#>  */
@property (nonatomic, strong) NSTimer   * collectTimer;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    collectTimes;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomChatModel   * collectModel;

/* svg是否正在执行 */
@property(nonatomic, assign) bool    isSvgAnimation;
@property(nonatomic, assign) bool    isJoinSvgAnimation;
@property(nonatomic, assign) bool    isSeatSvgAnimation;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * svgArr;
@property (nonatomic, strong) NSMutableArray   * joinArr;
@property (nonatomic, strong) NSMutableArray   * seatArr;


@end

@implementation EMOLiveViewController

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
        
    [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
    
//    [self requestLotteryInfo];
}

- (void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    
    [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDefault;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self EMOAddNotifiCationEvent];
    [EMOAnimationManager.shared fullServiceRemoveGifts];

    self.isShowGift=[EMOAPPTool giftShow];
    self.requestSeatIndex=-1;
    [self.view addSubview:self.musicFloatView];
//    [RCVoiceRoomEngine.sharedInstance setDelegate:self];

    if (CheckArrayNull(self.wheatUserList))
    {
        //空集合 统归首次进入拉去所有麦上信息
        NSMutableArray * userIdList =[self getSeatUserIdList];
        if (!CheckArrayNull(userIdList))
        {
            [self getSeatUserInfo:[userIdList componentsJoinedByString:@","]];
        }
        
    }

    [self getRoomInfoInitUI];


    self.svgArr = [NSMutableArray array];
    self.joinArr = [NSMutableArray array];
    self.seatArr = [NSMutableArray array];

    self.player.delegate = self;
    self.seatPlayer.delegate = self;
    self.joinPlayer.delegate = self;

}

-(void)getRoomInfoInitUI
{
    WS(weakSelf);

    [self getRoomDetailRequest:^{
        
        // 在获取房间详情之后调用
        [weakSelf.micsView showAllMicWithTemplate:weakSelf.roomDetailModel.template_type];
        // 绑定麦位信息
        [weakSelf.micsView bindMicsUserDetail:weakSelf.wheatList];

        // 绑定UI信息
        [weakSelf bindUI];
        
        // 绑定底部工具栏的信息
        [weakSelf.bottomView bindBootom:weakSelf.roomHostModel user:weakSelf.roomUserModel];
        
        [weakSelf bannerListRequest];
        
        [weakSelf joinLiveAction];

        [EMOAPPTool setGiftEffectShow:YES];
        [weakSelf getRoomUserListRequest];

    }];
}
// 绑定UI信息
- (void)bindUI{
    
    dispatch_async(dispatch_get_main_queue(), ^{
        
        [self.backgroundImgView emo_AFImage:self.roomDetailModel.backimg_url placehoderImage:@"EMO_room_bg_img"];
    
        // 绑定导航位置 房主、房间信息
  
        [self.naviView  bindHostUserInfo:self.roomHostModel room:self.roomDetailModel user:self.roomUserModel];
        
//        ///更新麦位魅力值打赏统计视图显隐
//    [self.micsView charmChange:self.roomHostModel.is_charm_status];
//    ///更新麦位房主魅力值
//    [self.micsView changeWheatCharm:IntToString(self.roomHostModel.charm)];
    ///更新麦位房主信息
   
        self.roomHostModel.seat_url=self.roomHostModel.dress_info.seat_url;
        [self.micsView bindRoomHostUserDetail:self.roomHostModel];
    
    
    
        [EMOLiveManager.shared setRoomAvatar:self.roomDetailModel.cover_url];
    
        WS(weakSelf);
        [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.peopleView.numLab.text = FORMAT(@"%zd人排队",listArray.count);
            });
        }];

        self.peopleView.hidden = YES;
        
        self.chatView.userInfo = self.roomUserModel;
   
        if (!self.roomUserModel.is_collect && self.roomUserModel.manager != 2) {
            [self collectTimerBegin];
        }
    
        self.redBtn.hidden = !self.roomDetailModel.is_redpakg;
        
        if (self.roomInfo)
        {
            EMORCRoomInfoModel *currenM =[EMORCRoomInfoModel new];
            if (!KStringIsNull(self.roomInfo.extra)) {
                currenM =[EMORCRoomInfoModel mj_objectWithKeyValues:[self.roomInfo.extra mj_JSONData]];
            }

            self.roomExtraModel=currenM;
            self.roomDetailModel.wheat_type = self.roomInfo.isFreeEnterSeat;

            [self.micsView showHostManagerSeat:self.roomExtraModel.showOwnerSeat];
            self.peopleView.hidden =!self.roomInfo.isFreeEnterSeat;
        }

    });
    

}

- (void)collectTimerBegin{
    
    if (!_collectTimer) {
        _collectTimer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(timerEvent) userInfo:nil repeats:YES];
        [[NSRunLoop currentRunLoop] addTimer:_collectTimer forMode:NSRunLoopCommonModes];
    }
}

- (void)timerEvent{
    _collectTimes ++;
        
    if (_collectTimes == 120) {
        
        _collectModel = EMORoomChatModel.new;
        _collectModel.opt = @"COLLECT_ROOM";
        _collectModel.is_collect = self.roomUserModel.is_collect;
        
        [self.chatView addNewMessage:_collectModel];
        
    }else if (_collectTimes == 240){
        
        [self.chatView collectMessageMove:_collectModel];
        
    }else if (_collectTimes == 360){
        
        [self.chatView collectMessageMove:_collectModel];
        
        [self invalidateTimer];
    }
    
}

- (void)collectAction{
    
    _collectModel.is_collect = YES;
    
    [self.chatView refreshChatList];
    
    [self invalidateTimer];
}

- (void)invalidateTimer
{
    _collectTimes = 0;
    
    if (_collectTimer) {
        
        [_collectTimer invalidate];
        _collectTimer = nil;
        
    }
    
}

- (void)roomSvgGift:(EMORoomChatModel *)model{
    
    if (!self.isShowGift)
    {
        return;
    }

    if (model && model.giftInfo.animation_url.length>0&&[model.giftInfo.animation_url containsString:@"svga"]) {
        [self.svgArr addObject:model];
    }
    
    if (self.svgArr.count>0 && !self.isSvgAnimation) {
        
        self.isSvgAnimation = YES;

        EMORoomChatModel *chatModel = self.svgArr.firstObject;
                
        [self setSVGAnimation:chatModel];
        
        [self.svgArr removeObject:chatModel];
        
    }
    

}

- (void)playJoinPlayer:(EMOUserInfo *)model{
    

    if (model && model.dress_info.join_url.length > 0&&[model.dress_info.join_url containsString:@"svga"]) {
        [self.joinArr addObject:model];
    }
    
    if (self.joinArr.count>0 && !self.isJoinSvgAnimation) {
        
        self.isJoinSvgAnimation = YES;

        EMOUserInfo *chatModel = self.joinArr.firstObject;

        [self setJoinSVGAnimation:chatModel];
        
        [self.joinArr removeObject:chatModel];
    }
    
}

- (void)playSeatPlayer:(EMOUserInfo *)model{

    if (model && model.dress_info.car_url.length > 0&&[model.dress_info.car_url containsString:@"svga"]) {
        [self.seatArr addObject:model];
    }
    
    if (self.seatArr.count>0 && !self.isSeatSvgAnimation) {
        
        self.isSeatSvgAnimation = YES;

        EMOUserInfo *chatModel = self.seatArr.firstObject;

        [self setSeatSVGAnimation:chatModel];
        
        [self.seatArr removeObject:chatModel];
        
    }
    
}

- (void)setSVGAnimation:(EMORoomChatModel *)model{
    
    WS(weakSelf);
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.paraer parseWithURL:URL(model.giftInfo.animation_url) completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            
            SVGAProtoMovieEntity *entity;
            [videoItem resetAudiosWithProtoObject:entity];
            
            weakSelf.player.videoItem = videoItem;
            [weakSelf.player startAnimation];
            weakSelf.player.hidden = NO;

            
        } failureBlock:^(NSError * _Nonnull error) {
            weakSelf.isSvgAnimation = NO;
                        
            [weakSelf roomSvgGift:nil];
        }];
    });

}

- (void)setJoinSVGAnimation:(EMOUserInfo *)model{
    
    [[SVGAParser new] parseWithURL:URL(model.dress_info.join_url) completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {

        NSString *nameStr = model.nickname.length > 7 ? FORMAT(@"%@...",[model.nickname substringToIndex:7]) : model.nickname;
        
        NSAttributedString *text = [[NSAttributedString alloc] initWithString:FORMAT(@"%@进房",nameStr) attributes:@{
                                                                                NSForegroundColorAttributeName: [UIColor whiteColor],
                                                                                NSFontAttributeName: PFSCMedium(20),
                                                                                }];
        [self.joinPlayer setAttributedText:text forKey:@"ruchang8"];
        self.joinPlayer.videoItem = videoItem;
        [self.joinPlayer startAnimation];
        self.joinPlayer.hidden = NO;

    } failureBlock:^(NSError * _Nonnull error) {
        self.isJoinSvgAnimation = NO;

        [self playJoinPlayer:nil];
    }];

}

- (void)setSeatSVGAnimation:(EMOUserInfo *)model{
    
    [[SVGAParser new] parseWithURL:URL(model.dress_info.car_url) completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
        
        self.seatPlayer.videoItem = videoItem;
        [self.seatPlayer startAnimation];
        self.seatPlayer.hidden = NO;
        
    } failureBlock:^(NSError * _Nonnull error) {
        self.isSeatSvgAnimation = NO;

        [self playSeatPlayer:nil];
    }];
}

// 结束动画
- (void)svgaPlayer:(SVGAPlayer *)player didAnimatedToPercentage:(CGFloat)percentage{

    if (percentage == 1) {
        
        if (player == self.player) {
            
            self.isSvgAnimation = NO;
            self.player.hidden = YES;
            [self roomSvgGift:nil];
            
        }else if (player == self.joinPlayer){
            
            self.isJoinSvgAnimation = NO;
            self.joinPlayer.hidden = YES;
            [self setJoinSVGAnimation:nil];
            
        }else{
            
            self.isSeatSvgAnimation = NO;
            self.seatPlayer.hidden = YES;
            [self setSeatSVGAnimation:nil];
            
        }

    }

}

- (void)dealloc{
    
    [self.player stopAnimation];
    [self.joinPlayer stopAnimation];
    [self.seatPlayer stopAnimation];

    [EMOAnimationManager.shared fullServiceRemoveGifts];
}

-(void)endAnimation
{
    [self.player stopAnimation];
    [self.joinPlayer stopAnimation];
    [self.seatPlayer stopAnimation];
    
    self.isSvgAnimation = NO;
    self.isJoinSvgAnimation = NO;
    self.isSeatSvgAnimation = NO;
    
}

@end
