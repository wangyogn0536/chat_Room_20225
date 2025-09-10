//
//  EMOTabbarController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "CYLTabBarController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOTabbarController : CYLTabBarController


- (instancetype)initWithContext:(nullable NSString *)context;

- (void)getTotalUnreadMessageCount;

-(void)clearUnreadCount;
@end

NS_ASSUME_NONNULL_END
