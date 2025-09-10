//
//  EMOHUDManager.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/10.
//

#import "EMOHUDManager.h"

@implementation EMOHUDManager

+ (instancetype)shareInstance {
    static EMOHUDManager * instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[EMOHUDManager alloc] init];
        
        [SVProgressHUD setDefaultStyle:SVProgressHUDStyleLight];
        [SVProgressHUD setDefaultAnimationType:SVProgressHUDAnimationTypeNative];
        [SVProgressHUD setDefaultMaskType:SVProgressHUDMaskTypeClear];
        
    });
    
    return instance;
}


- (void)show{
    [SVProgressHUD setDefaultStyle:SVProgressHUDStyleLight];
    [SVProgressHUD show];
}


- (void)showProgress:(NSString *)msg{
    [SVProgressHUD setDefaultStyle:SVProgressHUDStyleLight];
    [SVProgressHUD showWithStatus:msg];
}

- (void)showMessageCenter:(NSString *) msg{
    [SVProgressHUD setDefaultStyle:SVProgressHUDStyleDark];
    [SVProgressHUD showImage:IMAGE(@" ") status:msg];
    [SVProgressHUD dismissWithDelay:2];
}

+ (void)showMessageCenter:(NSString *) msg delay:(CGFloat)seconds{

    [SVProgressHUD showImage:IMAGE(@" ") status:msg];
    [SVProgressHUD dismissWithDelay:seconds];
}

- (void)showError:(NSString *)msg{
    [SVProgressHUD showErrorWithStatus:msg];
    [SVProgressHUD dismissWithDelay:2];
}

- (void)showSuccess:(NSString *)msg{
    [SVProgressHUD showSuccessWithStatus:msg];
    [SVProgressHUD dismissWithDelay:2];
}

- (void)showWithProgress:(CGFloat)progress msg:(NSString *)msg{
    [SVProgressHUD showProgress:progress status:msg];
}

- (void)hide{
    [SVProgressHUD dismiss];
}

@end
