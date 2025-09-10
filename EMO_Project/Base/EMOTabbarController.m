//
//  EMOTabbarController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOTabbarController.h"

#import "EMOHomeController.h"
#import "EMOMineController.h"
#import "EMOMessagChildViewController.h"

#import "EMOBaseCreatRoomView.h"

#import "EMOCreatRoomView.h"

#import "EMOLiveRoomViewController.h"

#import "EMOEMOViewController.h"

#import "EMOCYLPlusButton.h"
#import "DingDangViewViewController.h"


#define RANDOM_COLOR [UIColor colorWithHue: (arc4random() % 256 / 256.0) saturation:((arc4random()% 128 / 256.0 ) + 0.5) brightness:(( arc4random() % 128 / 256.0 ) + 0.5) alpha:1]

@interface EMOTabbarController ()<UITabBarControllerDelegate>

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * imgView;

/** <#statements#>  */
@property (nonatomic, strong) UIView   * badgeView;

@end

@implementation EMOTabbarController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    _imgView = UIImageView.new;

    self.view.backgroundColor = UIColor.blackColor;
    self.delegate = self;
    self.tabBar.translucent = NO;

    [self requestFlashScreen];
    [self getTotalUnreadMessageCount];
    [self EMOAddNotifiCationEvent];
    [self requestUserInfo];

}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    if (event==EMOActionEventNewMessage||event==EMOActionEventMessageRead)
    {
        [self getTotalUnreadMessageCount];
    }else if (event==EMOActionEventSwitchTabVC)
    {
        
    }
}


- (void)getTotalUnreadMessageCount{
    
    // 获取未读消息总数
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        [self requestOrderNums];
    });
}
-(void)requestOrderNums
{
    WS(weakSelf);
    [EMONetWork emo_get:api_playwith_get_orders_nums param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSString * orderNum =FORMAT(@"%@",response.data[@"nums"]);
            NSInteger count =[[RCCoreClient sharedCoreClient] getUnreadCount:@[@(ConversationType_PRIVATE)] containBlocked:YES];
            NSLog(@"____未读消息总数_%ld",count);
            
            NSInteger systemCount =[self getSystemNotiUnreadCount];
            NSLog(@"____系统消息总数_%ld",systemCount);

            count=orderNum.integerValue+count+USER.talkOrderNum+systemCount;

            dispatch_async(dispatch_get_main_queue(), ^{
                if (count>0) {
                    [weakSelf.viewControllers[1] cyl_showBadgeValue:IntToString(count) animationType:CYLBadgeAnimationTypeNone];
                }else
                {
                    [weakSelf.viewControllers[1] cyl_clearBadge];
                }
            });

        }else
        {
            NSInteger count =[[RCCoreClient sharedCoreClient] getUnreadCount:@[@(ConversationType_PRIVATE),@(ConversationType_SYSTEM)] containBlocked:YES];
            NSLog(@"____未读消息总数_%ld",count);
            NSInteger systemCount =[self getSystemNotiUnreadCount];
            NSLog(@"____系统消息总数_%ld",systemCount);

            count=count+USER.talkOrderNum+systemCount;

            dispatch_async(dispatch_get_main_queue(), ^{
                if (count>0) {
                    [weakSelf.viewControllers[1] cyl_showBadgeValue:IntToString(count) animationType:CYLBadgeAnimationTypeNone];
                }else
                {
                    [weakSelf.viewControllers[1] cyl_clearBadge];
                }
            });
        }
    }];
}

-(NSInteger)getSystemNotiUnreadCount
{
    NSInteger unRead =0;
    NSArray * converList =[[RCCoreClient sharedCoreClient] getConversationList:@[@(ConversationType_SYSTEM)]];
        
    NSString * systemNoti =@"system";
    
    NSString * orderNoti =@"systemOrder";

    NSString *systemNotiPix =FORMAT(@"%@%@",USER.info.im_info.prefix,systemNoti);
    
    NSString *orderNotiPix =FORMAT(@"%@%@",USER.info.im_info.prefix,orderNoti);

    
    for (RCConversation * conver in converList)
    {

        if ([conver.senderUserId isEqualToString:systemNotiPix]||[conver.senderUserId isEqualToString:orderNotiPix])
        {
            unRead =unRead+conver.unreadMessageCount;
            
        }
    }
    return unRead;
}

-(void)clearUnreadCount
{
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.viewControllers[1] cyl_clearBadge];
    });
}

// 获取闪屏页
- (void)requestFlashScreen{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_flashscreen param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            [weakSelf.imgView emo_AFImage:response.data[@"resource_url"] placehoderImage:@" " completed:^(UIImage * _Nonnull image, NSURL * _Nonnull url, BOOL isResult) {

                [USERDEFAULTS setValue:response.data[@"resource_url"] forKey:EMO_Screen_Image];
                [USERDEFAULTS setValue:response.data[@"jump_address"] forKey:EMO_Screen_Url];
                [USERDEFAULTS setValue:response.data[@"title"] forKey:EMO_Screen_Title];
                [USERDEFAULTS synchronize];
            }];
        }else
        {
            [USERDEFAULTS removeObjectForKey:EMO_Screen_Image];
            [USERDEFAULTS removeObjectForKey:EMO_Screen_Url];
            [USERDEFAULTS removeObjectForKey:EMO_Screen_Title];
            [USERDEFAULTS synchronize];
        }
    }];
    
}


- (instancetype)initWithContext:(nullable NSString *)context {

//    [EMOCYLPlusButton registerPlusButton];

    UIEdgeInsets imageInsets = UIEdgeInsetsZero;
    UIOffset titlePositionAdjustment = UIOffsetMake(0, -3.5);
    if (self = [super initWithViewControllers:[self viewControllersForTabBar]
                        tabBarItemsAttributes:[self tabBarItemsAttributesForTabBar]
                                  imageInsets:imageInsets
                      titlePositionAdjustment:titlePositionAdjustment
                                      context:context
                ]) {
        [self customizeTabBarAppearanceWithTitlePositionAdjustment:titlePositionAdjustment];

        self.delegate = self;
        self.navigationController.navigationBar.hidden = YES;
        self.tabBar.backgroundColor = FCOLOR(@"#121125");
        
        UITabBar *tabBarAppearance = [UITabBar appearance];
        [tabBarAppearance setBackgroundImage:[UIImage imageNamed:@"tabbar_background"]];

    }
    return self;
}

- (NSArray *)viewControllersForTabBar {
    UIViewController *firstNavigationController = [[CYLBaseNavigationController alloc]
                                                   initWithRootViewController:[NSClassFromString(@"DingDangViewViewController") new]];

//    
//    UIViewController *firstNavigationController = [[CYLBaseNavigationController alloc]
//                                                   initWithRootViewController:[NSClassFromString(@"NHomeViewController") new]];
    
    UIViewController *secondNavigationController = [[CYLBaseNavigationController alloc]
                                                    initWithRootViewController:[NSClassFromString(@"EMOEMOViewController") new]];

//    UIViewController *thirdNavigationController = [[CYLBaseNavigationController alloc]
//                                                   initWithRootViewController:[NSClassFromString(@"EMOLiveRoomViewController") new]];
//    thirdNavigationController.tabBarItem.tag = 3;

    UIViewController *fourthNavigationController = [[CYLBaseNavigationController alloc]
                                                    initWithRootViewController:[NSClassFromString(@"EMOMessagChildViewController") new]];
    
    UIViewController *fivethhNavigationController = [[CYLBaseNavigationController alloc]
                                                    initWithRootViewController:[NSClassFromString(@"EMOMineController") new]];

    NSArray *viewControllers = @[
                                 firstNavigationController,
//                                 secondNavigationController,
                                 fourthNavigationController,
                                 fivethhNavigationController
                                 ];
    return viewControllers;
}


- (NSArray *)tabBarItemsAttributesForTabBar {

    CGFloat firstXOffset = -12/2;
    NSDictionary *firstTabBarItemsAttributes = @{
                                                 CYLTabBarItemTitle : @"首页",
                                                 CYLTabBarItemImage : [self selectImage:IMAGE(@"EMO_home")] ,
                                                 CYLTabBarItemSelectedImage : [self selectImage:IMAGE(@"EMO_home_selected")] ,
                                                 CYLTabBarItemTitlePositionAdjustment: [NSValue valueWithUIOffset:UIOffsetMake(firstXOffset, -3.5)],
                                                 };
    CGFloat secondXOffset = (-25+2)/2;
    NSDictionary *secondTabBarItemsAttributes = @{
                                                  CYLTabBarItemTitle : @"情绪",
                                                  CYLTabBarItemImage : [self selectImage:IMAGE(@"EMO_rank")] ,
                                                  CYLTabBarItemSelectedImage : [self selectImage:IMAGE(@"EMO_rank_selected")] ,
                                                  CYLTabBarItemTitlePositionAdjustment: [NSValue valueWithUIOffset:UIOffsetMake(secondXOffset, -3.5)],
                                                  };
    
//    NSDictionary *thirdTabBarItemsAttributes = @{
//                                                 CYLTabBarItemTitle : @"聊天室",
//                                                 CYLTabBarItemImage : [self selectImage:IMAGE(@"EMO_room")] ,
//                                                 CYLTabBarItemSelectedImage : [self selectImage:IMAGE(@"EMO_room_selected")] ,
//                                                 CYLTabBarItemTitlePositionAdjustment: [NSValue valueWithUIOffset:UIOffsetMake(-secondXOffset, -3.5)],
//                                                 };
    
    NSDictionary *fourthTabBarItemsAttributes = @{
                                                  CYLTabBarItemTitle : @"消息",
                                                  CYLTabBarItemImage : [self selectImage:IMAGE(@"EMO_mess")] ,
                                                  CYLTabBarItemSelectedImage : [self selectImage:IMAGE(@"EMO_mess_selected")] ,
                                                  CYLTabBarItemTitlePositionAdjustment: [NSValue valueWithUIOffset:UIOffsetMake(-firstXOffset, -3.5)],
                                                  };
    
    NSDictionary *fivethTabBarItemsAttributes = @{
                                                  CYLTabBarItemTitle : @"我的",
                                                  CYLTabBarItemImage : [self selectImage:IMAGE(@"EMO_mine")] ,
                                                  CYLTabBarItemSelectedImage : [self selectImage:IMAGE(@"EMO_mine_selected")] ,
                                                  CYLTabBarItemTitlePositionAdjustment: [NSValue valueWithUIOffset:UIOffsetMake(-firstXOffset, -3.5)],
                                                  };
    
    NSArray *tabBarItemsAttributes = @[
                                       firstTabBarItemsAttributes,
//                                       secondTabBarItemsAttributes,
//                                       thirdTabBarItemsAttributes,
                                       fourthTabBarItemsAttributes,
                                       fivethTabBarItemsAttributes
                                       ];
    return tabBarItemsAttributes;
}

- (UIImage *)selectImage:(UIImage *)image{
    return [image imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal];
}

- (void)customizeTabBarAppearanceWithTitlePositionAdjustment:(UIOffset)titlePositionAdjustment {

    [self rootWindow].backgroundColor = [UIColor cyl_systemBackgroundColor];
    
    [self hideTabBarShadowImageView];
    [[UITabBarItem appearance] setTitleTextAttributes:@{NSForegroundColorAttributeName : FCOLOR(@"#999999"), NSFontAttributeName : PFSCRegular(10)} forState:UIControlStateNormal];
    [[UITabBarItem appearance] setTitleTextAttributes:@{NSForegroundColorAttributeName : FCOLOR(@"#6F70EB"), NSFontAttributeName : PFSCRegular(10)} forState:UIControlStateSelected];
    
    
    // 普通状态下的文字属性
    NSMutableDictionary *normalAttrs = [NSMutableDictionary dictionary];
    normalAttrs[NSForegroundColorAttributeName] = FCOLOR(@"#999999");
    normalAttrs[NSFontAttributeName] = [UIFont systemFontOfSize:10];
    
    // 选中状态下的文字属性
    NSMutableDictionary *selectedAttrs = [NSMutableDictionary dictionary];
    selectedAttrs[NSForegroundColorAttributeName] = FCOLOR(@"#6F70EB");
    selectedAttrs[NSFontAttributeName] = [UIFont systemFontOfSize:10];

    UITabBarItemAppearance *inlineLayoutAppearance = [[UITabBarItemAppearance  alloc] init];
    inlineLayoutAppearance.normal.titlePositionAdjustment = titlePositionAdjustment;

    // 设置文字属性
    [inlineLayoutAppearance.normal setTitleTextAttributes:normalAttrs];
    [inlineLayoutAppearance.selected setTitleTextAttributes:selectedAttrs];

    UITabBarAppearance *standardAppearance = [[UITabBarAppearance alloc] init];
    standardAppearance.stackedLayoutAppearance = inlineLayoutAppearance;
    standardAppearance.backgroundColor = FCOLOR(@"#FFFFFF");
    standardAppearance.shadowColor = FCOLOR(@"#FFFFFF");
    self.tabBar.standardAppearance = standardAppearance;
    CGRect rect = CGRectMake(0, 0, KSCREEN_W, 1);
    UIGraphicsBeginImageContext(rect.size);
    CGContextRef context = UIGraphicsGetCurrentContext();
    CGContextSetFillColorWithColor(context, [[UIColor clearColor] CGColor]);
    CGContextFillRect(context, rect);
    UIImage *img = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    [self.tabBar setBackgroundImage:img];
    [self.tabBar setShadowImage:img];
    
    self.tabBar.layer.shadowColor = FCOLOR(@"#999999").CGColor;
    self.tabBar.layer.shadowOffset = CGSizeMake(0, -2);
    self.tabBar.layer.shadowOpacity = 0.1;//阴影透明度，默认0

}


- (BOOL)tabBarController:(UITabBarController *)tabBarController shouldSelectViewController:(UIViewController *)viewController {
    // 如果点击了中间的controller
    if (viewController.tabBarItem.tag == 0) {

//        [self getUserBindCheck];

    }
    [self requestUserInfo];

    return YES;

}
-(void)checkUserRoomInfo
{
    WS(weakSelf);
    [EMOLiveManager.shared checkUserCreatRoomAuthSucces:^(NSInteger code) {
        if (code==0)
        {
            EMOCreatRoomView *creatRoomView = [[EMOCreatRoomView alloc]initWithFrame:weakSelf.view.bounds];
            
            [weakSelf.view addSubview:creatRoomView];
            [creatRoomView startAnimation];
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已创建过房间，是否进入" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{
                
//                [EMOLiveManager.shared joinRoomAction:code pwd:@""];
            }];
        }
    }];

}

- (void)getUserBindCheck{
    
    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
                
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            EMOUserBindModel *bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];

            if (bindModel.is_real_name == 1) {
                USER.info.is_real_name=1;
            }
        }
    }];
}

- (void)requestUserInfo{
    [EMONetWork emo_get:api_user_info param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            EMOUserInfoModel *infoModel = [EMOUserInfoModel mj_objectWithKeyValues:response.data];
            
            if (infoModel) {
                USER.info.avatar     = infoModel.avatar;
                USER.info.nickname   = infoModel.nickname;
                USER.info.sex        = infoModel.sex;
                USER.info.skill_info = infoModel.skill_info.mutableCopy;
                USER.info.nofity_yujian=infoModel.nofity_yujian;
                USER.info.show_center=infoModel.show_center;
                USER.info.transfer_status=infoModel.transfer_status;

            }
            [EMOAccountModel saveUerInfo:[USER.info mj_keyValues]];
        }
    }];
}

- (UIView *)badgeView{
    if (!_badgeView) {
        _badgeView = [UIView new];
        _badgeView.backgroundColor = UIColor.redColor;
        _badgeView.yy_radius = 4;
    }
    return _badgeView;
}

- (void)dealloc{
    
    [NOTIFICATIONCENTER removeObserver:self];
    
}

@end
