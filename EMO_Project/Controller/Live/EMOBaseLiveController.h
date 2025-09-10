//
//  EMOBaseLiveController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOBaseController.h"
#import <SVGAPlayer/SVGAPlayer.h>
#import <SVGAPlayer/SVGAParser.h>
#import <SVGAPlayer/SVGAVideoEntity.h>
//#import <SVGAPlayer/SVGAProtoMovieEntity.h>

#import "EMORoomModel.h"


#import "EMORoomNaviView.h"
#import "EMORoomBottomView.h"
#import "EMORoomMicsView.h"
#import "EMORoomChatView.h"
#import "EMORoomChatInputView.h"
#import "EMOBaseGiftView.h"
#import "EMORoomMusicView.h"
#import "EMORoomMusicFloatingView.h"
#import "EMORoomRowWheatView.h"
#import "EMOWheatPeopleView.h"
#import "EMORoomChatListView.h"

#import "EMOReportController.h"
#import "EMOShareSheetView.h"
#import "EMORoomDownTimeView.h"
#import "EMORoomBannerView.h"
#import "EMOAnimationManager.h"
#import "EMOScanAlertView.h"
#import "EMOAllMicGroupView.h"


#import "EMORoundPanView.h"
#import "EMOSuperRounndPanView.h"
//#import "EMOSanGuoView.h"
#import "EMORoomNoticeShowView.h"


#import <RCVoiceRoomLib/RCVoiceRoomEngine.h>


NS_ASSUME_NONNULL_BEGIN
@class RCVoiceRoomInfo;

@interface EMOBaseLiveController : EMOBaseController

/* 房间背景 **/
@property (nonatomic, strong) UIImageView   * backgroundImgView;
/* 滑动控件 **/
@property (nonatomic, strong) UIScrollView   * scrollView;
/* 主屏父视图 **/
@property (nonatomic, strong) UIView   * mainView;

/** 导航 view  */
@property (nonatomic, strong) EMORoomNaviView   * naviView;
/** 底部工具栏  */
@property (nonatomic, strong) EMORoomBottomView   * bottomView;

/** 麦位视图  */
@property (nonatomic, strong) EMORoomMicsView   * micsView;
/** 公屏视图  */
@property (nonatomic, strong) EMORoomChatView   * chatView;

/** 输入框视图  */
@property (nonatomic, strong) EMORoomChatInputView   * chatInputView;

/** 礼物视图  */
@property (nonatomic, strong) EMOBaseGiftView   * giftsView;

/** 音乐视图  */
@property (nonatomic, strong) EMORoomMusicView   * musicView;
/** 音乐悬浮窗  */
@property (nonatomic, strong) EMORoomMusicFloatingView   * musicFloatView;
/** 排麦  */
@property (nonatomic, strong) EMORoomRowWheatView   * wheatView;
/** 排麦按钮  */
@property (nonatomic, strong) EMOWheatPeopleView   * peopleView;
/** 聊天列表视图  */
@property (nonatomic, strong) EMORoomChatListView   * chatListView;
/** 分享面板  */
@property (nonatomic, strong) EMOShareSheetView   * shareView;
/** 红包按钮  */
@property (nonatomic, strong) UIButton   * redBtn;
/** 倒计时  */
@property (nonatomic, strong) EMORoomDownTimeView   * downTimeView;
/** banner  */
@property (nonatomic, strong) EMORoomBannerView   * bannerView;


@property (nonatomic, strong) EMOGameAnimationView  *gameView;


/** <#statements#>  */
@property (nonatomic, strong) EMOScanAlertView   * scanAlertView;
/** 全麦加群  */
@property (nonatomic, strong) EMOAllMicGroupView   * allMicGroupView;

@property (nonatomic, strong) UIImageView   * noticView;
@property (nonatomic, strong) EMORoomNoticeShowView   * noticShowView;

/** 房间详情  */
@property (nonatomic, strong) EMORoomModel   * roomDetailModel;
@property (nonatomic, strong) EMORCRoomInfoModel   * roomExtraModel;
/** 房主详情  */
@property (nonatomic, strong) EMOUserInfo   * roomHostModel;
/** 自己的信息  */
@property (nonatomic, strong) EMOUserInfo   * roomUserModel;
/** 麦位信息  */
@property (nonatomic, strong) NSMutableArray   * wheatList;
/** 麦位用户信息  */
@property (nonatomic, strong) NSMutableArray   * wheatUserList;

/** group id  */
@property (nonatomic, copy) NSString    *chatGroupID;

@property (nonatomic, assign) BOOL  isSeatIn;

/* svg动画 */
@property(nonatomic, strong) SVGAPlayer   * player;
/* <#name#> */
@property(nonatomic, strong) SVGAParser   * paraer;

/* 进场特效 svg动画 */
@property(nonatomic, strong) SVGAPlayer   * joinPlayer;
/* 座驾 svg动画 */
@property(nonatomic, strong) SVGAPlayer   * seatPlayer;

/** 礼物队列  */
@property (nonatomic, strong) NSMutableDictionary   * giftMicDic;

@property (nonatomic, assign) BOOL  isShowGift;


@end

NS_ASSUME_NONNULL_END
