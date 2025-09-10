//
//  AppDelegate+EMOMethod.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "AppDelegate+EMOMethod.h"
#import "EMOTabBarController.h"

@implementation AppDelegate (EMOMethod)
- (void)initWindow{
    
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
    self.window.backgroundColor = [UIColor whiteColor];
    [self.window makeKeyAndVisible];
    
    __block NSData *data = [USERDEFAULTS objectForKey:EMO_USERINFO];
    if (data) {
        NSDictionary *userDic =[NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingMutableLeaves error:nil];
         EMOAccountModel * user = [EMOAccountModel mj_objectWithKeyValues:userDic];
        
        if (user&&!KStringIsNull(user.token))
        {
            USER.info =user;
            
            [[EMOIMSDKManager shared] initRYIMSDK];
            [EMOIMSDKManager.shared loginIMSDK:^{
                NSLog(@"登录 IM SDK 成功");
            } fail:^{
                NSLog(@"登录 IM SDK 失败");
            }];
            
            if (![USERDEFAULTS objectForKey:EMO_Screen_Image])
            {
            
                NSData *data = [USERDEFAULTS objectForKey:EMO_Screen_Image];
                if (data)
                {
                    [AppDelegate switchRootViewController:@"EMOAdvertisController"];
                }else
                {
                    [AppDelegate switchRootViewController:@"EMOTabbarController"];
                }
            
            }else{
                
                [AppDelegate switchRootViewController:@"EMOTabbarController"];
            }
        }else{
            
            [AppDelegate switchRootViewController:@"EMOFirstLoginVC"];
        }

    }else{
        [AppDelegate switchRootViewController:@"EMOFirstLoginVC"];
    }
}

#pragma mark - UISceneSession
-(void)setBackgroundPlayMusic
{
    //获取音频会话
    AVAudioSession *session = [AVAudioSession sharedInstance];
   //设置后台播放
    [session setCategory:AVAudioSessionCategoryPlayback error:nil];
    //激活会话
    [session setActive:YES error:nil];
}


+ (void)switchRootViewController:(NSString *)vcStr{
    
    UIWindow *window = [UIApplication sharedApplication].windows.firstObject; // 获取当前app单例
    if ([vcStr isEqualToString:@"EMOTabbarController"]) {
        window.rootViewController = [[EMOTabbarController alloc]initWithContext:nil];
        
    }else{
        UINavigationController *nav = [[UINavigationController alloc]initWithRootViewController:[NSClassFromString(vcStr) new]];
        window.rootViewController = nav;
    }
    
}

+ (void)loginOutAction{
    
    if (EMOLiveManager.shared.roomIdStr.length > 0) { // 如果没有离开房间
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
    }
    USER.info.inRoom = 0;

    [EMOIMSDKManager.shared loginOut]; //断开IM
    
    [USERDEFAULTS removeObjectForKey:EMO_USERINFO];

    [EMOAccountModel cleanUserInfoMessage]; //清空个人信息
    
    [EMOLiveManager.shared loginOutLiveManager];
    
    [AppDelegate switchRootViewController:@"EMOFirstLoginVC"];

}
- (void)networkReachability{

    AFNetworkReachabilityManager *manager = [AFNetworkReachabilityManager sharedManager];

    [manager setReachabilityStatusChangeBlock:^(AFNetworkReachabilityStatus status) {
        switch (status) {
            case AFNetworkReachabilityStatusUnknown:
                
                EMOAPPTool.shared.networkType = EMONetWork_Unknown;
                
                break;
            case AFNetworkReachabilityStatusNotReachable:
                
                EMOAPPTool.shared.networkType = EMONetWork_Reachable;
                
                HUD(@"网络出错，请检查您的网络！");
                break;
            case AFNetworkReachabilityStatusReachableViaWWAN:
                
                EMOAPPTool.shared.networkType = EMONetWork_4G;
                
                break;
            case AFNetworkReachabilityStatusReachableViaWiFi:
                
                EMOAPPTool.shared.networkType = EMONetWork_WIFI;
                
                break;
                
            default:
                break;
        }
    }];
    
    // 开启监测
    [manager startMonitoring];
}


@end
