//
//  AppDelegate+EMOMethod.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "AppDelegate.h"

NS_ASSUME_NONNULL_BEGIN

@interface AppDelegate (EMOMethod)
- (void)initWindow;

-(void)setBackgroundPlayMusic;

+ (void)switchRootViewController:(NSString *)vcStr;

// 退出登录
+ (void)loginOutAction;

- (void)networkReachability;

@end

NS_ASSUME_NONNULL_END
