//
//  EMOBaseLiveController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOBaseLiveController.h"
#import "IQKeyboardManager.h"


@interface EMOBaseLiveController ()<UIScrollViewDelegate,EMOGiftViewDelegate>

@end

@implementation EMOBaseLiveController

- (UIImageView *)backgroundImgView{
    if (!_backgroundImgView) {
        _backgroundImgView = [UIImageView new];
        _backgroundImgView.contentMode = 2;
        _backgroundImgView.image = IMAGE(@"EMO_room_bg_img");

    }
    return _backgroundImgView;
}

- (UIScrollView *)scrollView{
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc]init];
        _scrollView.contentSize = SIZE(KSCREEN_W, KSCREEN_H - 17 - kNavHeight);
        _scrollView.pagingEnabled = YES;
        _scrollView.delegate = self;
        _scrollView.showsHorizontalScrollIndicator = NO;
        _scrollView.bounces = NO;
        [self.view addSubview:_scrollView];
    }
    return _scrollView;
}
- (NSMutableArray *)wheatUserList
{
    if (!_wheatUserList)
    {
        _wheatUserList=[NSMutableArray array];
    }
    return _wheatUserList;
}
- (EMORoomNaviView *)naviView{
    if (!_naviView) {
        _naviView = [[EMORoomNaviView alloc]init];
        [self.view addSubview:_naviView];
    }
    return _naviView;
}

- (EMORoomBottomView *)bottomView{
    if (!_bottomView) {
        _bottomView = [[EMORoomBottomView alloc]init];
        [self.mainView addSubview:_bottomView];
    }
    return _bottomView;
}

- (UIView *)mainView{
    if (!_mainView) {
        _mainView = [UIView new];
        _mainView.frame = FRAME(0, 0, KSCREEN_W, KSCREEN_H - 17 - kNavHeight);
        AdjustsScrollViewInsetNever(self, _scrollView);
        [self.scrollView addSubview:_mainView];
    }
    return _mainView;
}

- (EMORoomMicsView *)micsView{
    if (!_micsView) {
        _micsView = [[EMORoomMicsView alloc]init];
        [self.mainView addSubview:_micsView];
    }
    return _micsView;
}

- (EMORoomChatView *)chatView{
    if (!_chatView) {
        _chatView = [[EMORoomChatView alloc]init];
        [self.mainView addSubview:_chatView];
    }
    return _chatView;
}

- (UIImageView *)noticView{
    if (!_noticView) {
        _noticView = [[UIImageView alloc]initWithImage:IMAGE(@"myroomnotice")];
        _noticView.userInteractionEnabled=YES;
        WS(weakSelf);
        [_noticView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf.noticShowView updateDetail:weakSelf.roomDetailModel.note];
            
//            UIWindow *window = [UIApplication sharedApplication].keyWindow;
            [weakSelf.noticShowView showInView:weakSelf.view];

        }];
        [self.view addSubview:_noticView];
    }
    return _noticView;
}

- (EMORoomNoticeShowView *)noticShowView{
    if (!_noticShowView) {
        _noticShowView = [[EMORoomNoticeShowView alloc] initWithFrame:self.view.bounds];
    }
    return _noticShowView;
}

- (EMORoomChatInputView *)chatInputView{
    if (!_chatInputView) {
        _chatInputView = [[EMORoomChatInputView alloc]init];
        [self.view addSubview:_chatInputView];
    }
    return _chatInputView;
}

- (EMOBaseGiftView *)giftsView{
    if (!_giftsView) {
        _giftsView = [[EMOBaseGiftView alloc]initWithFrame:self.view.bounds user:self.roomHostModel];
        _giftsView.giftDelegate = self;
    }
    return _giftsView;
}

- (EMORoomMusicView *)musicView{
    if (!_musicView) {
        _musicView = [[EMORoomMusicView alloc]initWithFrame:self.view.bounds];
        _musicView.hidden = YES;
        [self.view addSubview:_musicView];
    }
    return _musicView;
}

- (EMORoomMusicFloatingView *)musicFloatView{
    if (!_musicFloatView) {
        _musicFloatView = [[EMORoomMusicFloatingView alloc]initWithFrame:FRAME(KSCREEN_W-60, (KSCREEN_H)/2 - 100, 60, 64)];
        _musicFloatView.hidden = YES;
    }
    return _musicFloatView;
}

- (EMORoomRowWheatView *)wheatView{
    
    if (!_wheatView) {
        _wheatView = [[EMORoomRowWheatView alloc]initWithFrame:self.view.bounds];
        [self.view addSubview:_wheatView];
    }
    return _wheatView;
}

- (EMOWheatPeopleView *)peopleView{
    if (!_peopleView) {
        _peopleView = [[EMOWheatPeopleView alloc]init];
        _peopleView.hidden = YES;
        [_peopleView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomWheatMic, @{});
        }];
        [self.view addSubview:_peopleView];
    }
    return _peopleView;
}

- (EMORoomChatListView *)chatListView{
    if (!_chatListView) {
        _chatListView = [[EMORoomChatListView alloc]initWithFrame:self.view.bounds];
        [self.view addSubview:_chatListView];
    }
    return _chatListView;
}

- (EMOShareSheetView *)shareView{
    if (!_shareView) {
        _shareView = [[EMOShareSheetView alloc]initWithFrame:RootVC.view.bounds type:1];
        [self.view addSubview:_shareView];
    }
    _shareView.ID = self.roomDetailModel.room_id;
    return _shareView;
}

- (UIButton *)redBtn{
    if (!_redBtn) {
        _redBtn = [UIButton buttonWithImage:@"EMO_room_img_42"];
        _redBtn.hidden = YES;
        [_redBtn addTarget:self action:@selector(openRedBoxAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _redBtn;
}

- (EMORoomDownTimeView *)downTimeView{
    if (!_downTimeView) {
        _downTimeView = [[EMORoomDownTimeView alloc]initWithFrame:FRAME((KSCREEN_W-240)/2, (KSCREEN_H-260)/2, 240, 260)];
    }
    return _downTimeView;
}

- (EMORoomBannerView *)bannerView{
    
    if (!_bannerView) {
        _bannerView = [[EMORoomBannerView alloc]init];
        _bannerView.hidden = YES;
        [self.view addSubview:_bannerView];
    }
    return _bannerView;
    
}

- (SVGAPlayer *)player{
    if (!_player) {
        _player = [[SVGAPlayer alloc]init];
        _player.userInteractionEnabled = NO;
        _player.loops = 1;
        _player.contentMode = 2;
    }
    return _player;
}

- (SVGAPlayer *)joinPlayer{
    if (!_joinPlayer) {
        _joinPlayer = [[SVGAPlayer alloc]init];
        _joinPlayer.userInteractionEnabled = NO;
        _joinPlayer.loops = 1;
        _joinPlayer.contentMode = 1;
    }
    return _joinPlayer;
}

- (SVGAPlayer *)seatPlayer{
    if (!_seatPlayer) {
        _seatPlayer = [[SVGAPlayer alloc]init];
        _seatPlayer.userInteractionEnabled = NO;
        _seatPlayer.loops = 1;
        _seatPlayer.contentMode = 2;
    }
    return _seatPlayer;
}

- (SVGAParser *)paraer{
    if (!_paraer) {
        _paraer = [[SVGAParser alloc]init];
    }
    return _paraer;
}

- (NSMutableDictionary *)giftMicDic{
    if (!_giftMicDic) {
        _giftMicDic = [NSMutableDictionary dictionary];
    }
    return _giftMicDic;
}

- (EMOAllMicGroupView *)allMicGroupView{
    if (!_allMicGroupView) {
        _allMicGroupView = [[EMOAllMicGroupView alloc]init];
        _allMicGroupView.hidden = YES;
        [self.view addSubview:_allMicGroupView];
    }
    return _allMicGroupView;
}
- (void)viewDidLoad {
    [super viewDidLoad];


    [self.view addSubview:self.backgroundImgView];
    [self.view addSubview:self.scrollView];
//    self.scrollView.contentOffset = CGPointMake(KSCREEN_W, 0);
    
    [self.backgroundImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];

    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(17+kNavHeight);
    }];

    [self.naviView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo((kStatusBarHeight));
        make.height.mas_equalTo(75);
    }];
    [self.noticView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.mas_equalTo(self.naviView.mas_bottom).offset(-25);
        make.size.mas_equalTo(SIZE(30, 30));
    }];

    
    [self.peopleView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(0);
        make.top.mas_equalTo(kStatusBarHeight + 53);
        make.size.mas_equalTo(SIZE(76, 27));
    }];
    
    CGFloat itemW =(KSCREEN_W-14)/4;
    CGFloat bottomHeight =36;
    CGFloat micHeight =(itemW+bottomHeight)*3;

    [self.micsView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.height.mas_equalTo(micHeight);
        make.top.mas_equalTo(self.naviView.bottom);
    }];

    
    [self.chatView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(self.micsView.mas_bottom).offset(2);
        make.right.mas_equalTo(-119);
        make.bottom.mas_equalTo(self.bottomView.mas_top);
    }];
    
    
    [self.bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.bottom.mas_equalTo(-kTabBottomHeight - 10);
        make.height.mas_equalTo(46);
    }];
    
    
    [self.chatInputView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    
//    [self.scrollView addSubview:self.userListView];
//    [self.scrollView addSubview:self.rankListView];

     
    [self.view addSubview:self.redBtn];
    [self.redBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(self.micsView.mas_bottom).offset(35);
        make.size.mas_equalTo(SIZE(50, 50));
    }];
    
    [self.bannerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.bottom.mas_equalTo(self.bottomView.mas_top).offset(-30);
        make.size.mas_equalTo(SIZE(70, 70));
    }];
    
    [self.allMicGroupView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(SIZE(50, 70));
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(self.bannerView.mas_bottom).offset(15);
    }];
    
    NSNumber * peopleVolume = [USERDEFAULTS objectForKey:EMO_People_Voice];
    if (peopleVolume) {
        [EMOAPPTool setPeopleVolume:peopleVolume.integerValue];
    }else {
        [EMOAPPTool setPeopleVolume:100];
    }
    NSNumber * musicVolume = [USERDEFAULTS objectForKey:EMO_Music_Voice];
    if (musicVolume) {
        [EMOAPPTool setMusicVolume:musicVolume.integerValue];
    }else {
        [EMOAPPTool setMusicVolume:100];
    }
    
    
// 60  
    
    [self.view addSubview:self.player];
    [self.view bringSubviewToFront:self.player];
    
    [self.view addSubview:self.seatPlayer];
    [self.view bringSubviewToFront:self.seatPlayer];
    
    [self.view addSubview:self.joinPlayer];
    [self.view bringSubviewToFront:self.joinPlayer];
    
    [self.player mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.top.mas_equalTo(0);
    }];
    
    [self.seatPlayer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.top.mas_equalTo(0);
    }];
    
    [self.joinPlayer mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(kStatusBarHeight + 130);
        make.height.mas_equalTo(70);
    }];

}


//- (BOOL)prefersStatusBarHidden {
//    return YES;
//}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    
    if([self.navigationController respondsToSelector:@selector(interactivePopGestureRecognizer)]) {
        self.navigationController.interactivePopGestureRecognizer.enabled = NO;
    }
    
    self.fd_interactivePopDisabled = YES;
    [UIApplication sharedApplication].idleTimerDisabled = YES;
        
}

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    
    if([self.navigationController respondsToSelector:@selector(interactivePopGestureRecognizer)]) {
        self.navigationController.interactivePopGestureRecognizer.enabled = YES;
    }
    
    self.fd_interactivePopDisabled = NO;
    [UIApplication sharedApplication].idleTimerDisabled = NO;
        
}

- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    
    [[IQKeyboardManager sharedManager] setEnable:NO];
    [IQKeyboardManager.sharedManager setEnableAutoToolbar:NO];

    

    NSLog(@"____未读消息总数_%ld",[[RCIMClient sharedRCIMClient] getTotalUnreadCount]);
    //        self.bottomView.chatBtn.selected = totalCount;
    
}



- (void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    
    [[IQKeyboardManager sharedManager] setEnable:YES];
    [IQKeyboardManager.sharedManager setEnableAutoToolbar:YES];
    
}

//- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
//
//    CGFloat offsetX = scrollView.contentOffset.x;
//
//    if (offsetX == 0) {
//
//        [self.userListView headerRefreshAction];
//
//    }else if (offsetX == KSCREEN_W){
//
//    }else{
//
//    }
//
//}
//

- (void)openRedBoxAction{
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomOpenRed, @{});
}


@end
