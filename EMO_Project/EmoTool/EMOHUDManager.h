//
//  EMOHUDManager.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/10.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOHUDManager : NSObject

+ (instancetype)shareInstance;

//  加载菊花,
- (void)show;

//  加载菊花,带文字
- (void)showProgress:(NSString *) msg;

//  显示文字(中间显示)
- (void)showMessageCenter:(NSString *) msg;
+ (void)showMessageCenter:(NSString *) msg delay:(CGFloat)seconds;

//  显示成功提示
- (void)showSuccess:(NSString *) msg;

//  显示失败提示
- (void)showError:(NSString *) msg;

// 加载进度
- (void)showWithProgress:(CGFloat)progress msg:(NSString *)msg;

//  隐藏
- (void)hide;


@end

NS_ASSUME_NONNULL_END
