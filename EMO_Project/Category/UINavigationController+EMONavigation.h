//
//  UINavigationController+EMONavigation.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UINavigationController (EMONavigation)

- (void)popViewControllerClass:(Class)aClass animated:(BOOL)animated;

- (void)popViewControllerClass:(Class)aClass otherClass:(Class)bClass animated:(BOOL)animated;

- (void)popViewControllerClass:(Class)aClass jumpVC:(UIViewController *)vc animated:(BOOL)animated;

- (void)popViewControllerClass:(Class)aClass OtherWiseToRootVC:(BOOL)toRootVC;


@end

NS_ASSUME_NONNULL_END
