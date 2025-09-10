//
//  AppDelegate.m
//  EMO_Project
//
//  Created by MiaoMi on 2021/7/14.
//

#import "AppDelegate.h"
#import "AppDelegate+EMOThird.h"
#import "EMOFirstLoginVC.h"
#import "EMOMainWalletVC.h"
#import "EMOCharmWithdrawalVC.h"

#import <UserNotifications/UserNotifications.h>

@interface AppDelegate ()<WXApiDelegate>

@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    
    [self registerThird];

    [EMOAPPTool.shared systemVersionUpdate];

    [self initWindow];
    [self registerAPNApplication:application];

    [self setBackgroundPlayMusic];
    

    [self networkReachability];
    
    return YES;
}

- (BOOL)application:(UIApplication *)app openURL:(NSURL *)url options:(NSDictionary<UIApplicationOpenURLOptionsKey,id> *)options{
    
//    if ([url.host isEqualToString:@"safepay"]) {
//            //跳转支付宝钱包进行支付，处理支付结果
//            [[AlipaySDK defaultService] processOrderWithPaymentResult:url standbyCallback:^(NSDictionary *resultDic) {
//                NSLog(@"result = %@",resultDic);
//            }];
//
//        return YES;
//        }
    
    return [WXApi handleOpenURL:url delegate:self];
}

- (BOOL)application:(UIApplication *)application continueUserActivity:(NSUserActivity *)userActivity restorationHandler:(void (^)(NSArray * _Nullable))restorationHandler{
       
    //其他第三方回调； 
    return [WXApi handleOpenUniversalLink:userActivity delegate:self];
}

- (BOOL)application:(UIApplication *)application openURL:(NSURL *)url sourceApplication:(NSString *)sourceApplication annotation:(id)annotation{
    return  [WXApi handleOpenURL:url delegate:self];
}

- (BOOL)application:(UIApplication *)application handleOpenURL:(NSURL *)url{
    return [WXApi handleOpenURL:url delegate:self];
}

- (void)applicationDidBecomeActive:(UIApplication *)application
{
    //进入前台
    EMO_NOTIFICATION_OBJ(EMOMainWalletVC.class, EMOActionEventPayResult, @{});
}
// 注册通知，接收接听来电
- (void)registerAPNApplication:(UIApplication *)application {
    // iOS10 以上
    UNUserNotificationCenter *center = [UNUserNotificationCenter currentNotificationCenter];
    [center requestAuthorizationWithOptions:(UNAuthorizationOptionAlert + UNAuthorizationOptionSound) completionHandler:^(BOOL granted, NSError *_Nullable error) {

        
    }];
    [application registerForRemoteNotifications];
}


- (void)application:(UIApplication *)application
    didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken
{
    [[RCIMClient sharedRCIMClient] setDeviceTokenData:deviceToken];
}
//失败回调
- (void)application:(UIApplication *)application didFailToRegisterForRemoteNotificationsWithError:(NSError *)error {
    //Optional
    NSLog(@"did Fail To Register For Remote Notifications With Error: %@", error);
}

- (void)applicationWillResignActive:(UIApplication *)application {
    RCConnectionStatus status = [[RCIMClient sharedRCIMClient] getConnectionStatus];
    if (status != ConnectionStatus_SignOut) {
        NSInteger unreadMsgCount =[[RCIMClient sharedRCIMClient] getTotalUnreadCount];

        application.applicationIconBadgeNumber = unreadMsgCount;
    }
}


- (void)application:(UIApplication *)application didReceiveRemoteNotification:(NSDictionary *)userInfo {
    /**
     * 获取融云推送服务扩展字段2
     */
    NSLog(@"recordLaunchOptions123");

    NSDictionary *pushServiceData = [[RCIMClient sharedRCIMClient] getPushExtraFromRemoteNotification:userInfo];
    if (pushServiceData) {
        NSLog(@"该远程推送包含来自融云的推送服务");
        for (id key in [pushServiceData allKeys]) {
            NSLog(@"key = %@, value = %@", key, pushServiceData[key]);
        }
    } else {
        NSLog(@"该远程推送不包含来自融云的推送服务");
    }
}

- (void)recordLaunchOptions:(NSDictionary *)launchOptions {
    /**
     * 获取融云推送服务扩展字段1
     */
    NSLog(@"recordLaunchOptions456");

    NSDictionary *pushServiceData = [[RCIMClient sharedRCIMClient] getPushExtraFromLaunchOptions:launchOptions];
    if (pushServiceData) {
        NSLog(@"该启动事件包含来自融云的推送服务");
        for (id key in [pushServiceData allKeys]) {
            NSLog(@"%@", pushServiceData[key]);
        }
    } else {
        NSLog(@"该启动事件不包含来自融云的推送服务");
    }
    //打印原始的远程推送内容
    NSDictionary *remoteNotificationUserInfo = launchOptions[UIApplicationLaunchOptionsRemoteNotificationKey];
    if (remoteNotificationUserInfo) {
        NSLog(@"远程推送原始内容为 %@", remoteNotificationUserInfo);
    }
}

//- (void)applicationDidEnterBackground:(UIApplication *)application {
//    [[UIApplication sharedApplication] beginBackgroundTaskWithExpirationHandler:nil];
//}
//
//- (void)applicationWillTerminate:(UIApplication *)application
//{
//    if ([EMOLiveManager shared].inRoom==1)
//    {
//        [[EMOLiveManager shared] closeRoomAction];
//    }
//}

@end
