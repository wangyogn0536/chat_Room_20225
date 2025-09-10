//
//  UINavigationController+EMONavigation.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "UINavigationController+EMONavigation.h"

@implementation UINavigationController (EMONavigation)

- (void)popViewControllerClass:(Class)aClass animated:(BOOL)animated {
    NSArray *ctrlArray = self.viewControllers;

    for (NSInteger i = ctrlArray.count - 1; i >= 0; i--) {
        UIViewController *ctrl = [ctrlArray objectOrNilAtIndex:i];
        if ([ctrl isKindOfClass:aClass]) {
            [self popToViewController:ctrl animated:animated];
            return;
        }
    }
    [self popViewControllerAnimated:YES];
}

- (void)popViewControllerClass:(Class)aClass otherClass:(Class)bClass animated:(BOOL)animated {
    NSArray *ctrlArray = self.viewControllers;
    for (NSInteger i = ctrlArray.count - 1; i >= 0; i--) {
        UIViewController *ctrl = [ctrlArray objectOrNilAtIndex:i];
        if ([ctrl isKindOfClass:aClass]) {
            [self popToViewController:ctrl animated:animated];
            return;
        }
    }

    for (NSInteger i = ctrlArray.count - 1; i >= 0; i--) {
        UIViewController *ctrl = [ctrlArray objectOrNilAtIndex:i];
        if ([ctrl isKindOfClass:bClass]) {
            [self popToViewController:ctrl animated:animated];
            return;
        }
    }

    [self popViewControllerAnimated:YES];
}

- (void)popViewControllerClass:(Class)aClass jumpVC:(UIViewController *)vc animated:(BOOL)animated {
    NSArray *ctrlArray = self.viewControllers;
    for (NSInteger i = ctrlArray.count - 1; i >= 0; i--) {
        UIViewController *ctrl = [ctrlArray objectOrNilAtIndex:i];
        if ([ctrl isKindOfClass:aClass]) {
            [self popToViewController:ctrl animated:animated];
            return;
        }
    }
    [self pushViewController:vc animated:YES];
}

- (void)popViewControllerClass:(Class)aClass OtherWiseToRootVC:(BOOL)toRootVC {
    NSArray *ctrlArray = self.viewControllers;
    for (NSInteger i = ctrlArray.count - 1; i >= 0; i--) {
        UIViewController *ctrl = [ctrlArray objectOrNilAtIndex:i];
        if ([ctrl isKindOfClass:aClass]) {
            [self popToViewController:ctrl animated:YES];
            return;
        }
    }
    if (toRootVC == YES) {
        [self popToRootViewControllerAnimated:YES];
    } else {
        [self popViewControllerAnimated:YES];
    }
}



@end
