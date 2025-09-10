//
//  EMOBaseUserDetailVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOBaseController.h"

#import "EMODetailUserInfoView.h" // 资料
#import "EMODetailUserGiftsView.h" // 礼物

#import "EMOUserDetailHeaderView.h"
#import "EMODetailInfoNaviView.h"

#import "JXCategoryView.h"
#import "JXPagerView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOBaseUserDetailVC : EMOBaseController

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;

@property (nonatomic, strong) JXPagerView *pagingView;

/* 资料 **/
@property (nonatomic, strong) EMODetailUserInfoView   * userInfoView;
/* 礼物 **/
@property (nonatomic, strong) EMODetailUserGiftsView   * userGiftsView;

/* header View **/
@property (nonatomic, strong) EMOUserDetailHeaderView   * headerView;

/* 导航栏 **/
@property (nonatomic, strong) EMODetailInfoNaviView   * naviView;

/* <#statements#> **/
@property (nonatomic, strong) UIButton   * editBtn;

/** <#statements#>  */
@property (nonatomic, strong) UIView   * otherView;

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfoModel   * infoModel;

/** 关注  */
@property (nonatomic, strong) UIButton   * focuBtn;

/** 是否房间进入  */
@property (nonatomic, assign) BOOL    isRoomCome;

@end

NS_ASSUME_NONNULL_END
