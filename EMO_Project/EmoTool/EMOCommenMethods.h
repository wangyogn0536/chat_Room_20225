//
//  EMOCommenMethods.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOCommenMethods : NSObject

@property (nonatomic,strong) id tempPime;

/**
 获取当前VC
 
 @return return value description
 */
+ (UIViewController *)currentVC;

/**
 弹框 UIAlertViewController sheet
 
 @param title 标题
 @param message 提示语
 @param cancelButtonTitle 取消按钮
 @param titleArray 按钮标题数组
 @param cancelBlock 取消回调
 @param sureBlock 确定回调
 */
+ (UIAlertController *)showSheetViewWithTitle:(NSString *)title
                                      message:(NSString *)message
                            cancelButtonTitle:(NSString *)cancelButtonTitle
                                   titleArray:(NSArray <NSString *>*)titleArray
                                  cancelBlock:(void(^)(void))cancelBlock
                                    sureBlock:(void(^)(UIAlertAction *action))sureBlock;

/**
 倒计时
 
 @param allSecond 总秒数
 @param perSecond 每秒回调
 @param end 结束回调
 */
+ (void)countDownWithAllSecond:(NSInteger)allSecond
                     perSecond:(void(^)(NSInteger second))perSecond
                           end:(void(^)(void))end;

/// 弹框 UIAlertViewController 取消 + 确定 alert
/// @param title 标题
/// @param message  提示语
/// @param cancelButtonTitle 取消按钮
/// @param sureButtonTitle 确定按钮
/// @param cancelBlock 取消回调
/// @param sureBlock 确定回调
+ (UIAlertController *)showAlertTitle:(NSString *)title
                              message:(NSString *)message
                    cancelButtonTitle:(NSString *)cancelButtonTitle
                      sureButtonTitle:(NSString *)sureButtonTitle
                          cancelBlock:(void(^)(void))cancelBlock
                            sureBlock:(void(^)(void))sureBlock;

@end

NS_ASSUME_NONNULL_END
