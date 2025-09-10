//
//  UITabBar+EMOBadge.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UITabBar (EMOBadge)

- (void)showBadgeOnItemIndex:(NSInteger)index count:(NSInteger)count;   ///<显示小红点
 
- (void)hideBadgeOnItemIndex:(NSInteger)index;  ///<隐藏小红点

@end

NS_ASSUME_NONNULL_END
