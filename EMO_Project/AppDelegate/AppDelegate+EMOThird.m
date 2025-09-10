//
//  AppDelegate+EMOThird.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "AppDelegate+EMOThird.h"

#import "IQKeyboardManager.h"

@implementation AppDelegate (EMOThird)
- (void)registerThird{
            
    [RCIMClient sharedRCIMClient].logLevel = RC_Log_Level_None;

    [WXApi registerApp:Wechat_Appid universalLink:Link];

    [ShareSDK registPlatforms:^(SSDKRegister *platformsRegister) {
        [platformsRegister setupWeChatWithAppId:Wechat_Appid appSecret:Wechat_AppSecret universalLink:Link];
        [platformsRegister setupQQWithAppId:QQ_Appid appkey:QQ_AppKey enableUniversalLink:NO universalLink:QQ_Link];
    }];
    
//     打开目前所支持的所有安全保护
    [LSSafeProtector openSafeProtectorWithIsDebug:EMO_TEST_ENVIRONMENT block:^(NSException *exception, LSSafeProtectorCrashType crashType) {
        if (exception) {
            NSLog(@"程序异常----------------------------------%@", exception.reason);
        }
    }];
    
    [[IQKeyboardManager sharedManager] setEnable:YES];

    [[IQKeyboardManager sharedManager] setToolbarDoneBarButtonItemText:@"收起"];
    [IQKeyboardManager sharedManager].shouldResignOnTouchOutside = YES;

    BuglyConfig *config = [[BuglyConfig alloc] init];
    [Bugly startWithAppId:EMO_Bugly_Appid config:config];
    config.unexpectedTerminatingDetectionEnable = YES;
    config.blockMonitorEnable = YES;
    config.debugMode = YES;
    config.version = APP_VERSION;
    config.deviceIdentifier = [[[UIDevice currentDevice] identifierForVendor] UUIDString];

}

//适用目前所有iOS版本
-(BOOL)application:(UIApplication *)application openURL:(NSURL *)url sourceApplication:(NSString *)sourceApplication annotation:(id)annotation{
    //其他第三方回调；
    return YES;
}

//iOS9以上，会优先走这个方法
- (BOOL)application:(UIApplication *)app openURL:(NSURL *)url options:(nonnull NSDictionary *)options{
    //其他第三方回调；
     return YES;
}


@end
