//
//  UIButton+EMOExtension.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/8.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^TouchBlock)(UIButton *button);

@interface UIButton (EMOExtension)

/** 点击block */
- (void)addTouchHandler:(TouchBlock)handler;

/** 显示菊花 */
- (void)showIndicator:(UIActivityIndicatorViewStyle)style;

/** 隐藏菊花 */
-(void)hideIndicator;

@end

NS_ASSUME_NONNULL_END
