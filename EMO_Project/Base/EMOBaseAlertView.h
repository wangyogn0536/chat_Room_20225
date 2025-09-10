//
//  EMOBaseAlertView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^EMOActionViewDidTapMaskHandler)(void);

typedef NS_ENUM(NSUInteger,EMOActionViewAnimations) {
    EMOActionViewAnimationActionSheet,
    EMOActionViewAnimationAlert,
    EMOActionViewAnimationClearAlert,
};

const static CGFloat EMOActionViewAnimationDuration = 0.25;
const static CGFloat EMOActionViewMaskShowAlpha = 0.5;
const static CGFloat EMOActionViewMaskDismissAlpha = 0.0;

@interface EMOBaseAlertView : UIView


@property (nonatomic, assign) NSTimeInterval animationDuration;

@property (nonatomic, assign) NSTimeInterval delay;
@property (nonatomic, assign) UIViewAnimationOptions animationOptions;
@property (nonatomic, assign) EMOActionViewAnimations actionAnimations;

@property (readonly, getter=isVisible) BOOL visible;

@property (nonatomic, assign) BOOL tapMaskDismiss;

@property (nonatomic, copy) EMOActionViewDidTapMaskHandler didTapMaskHandler;

@property (nonatomic, assign) BOOL showInView;

@property (nonatomic, readonly) UIControl * mask;

/* 取消回调 */
@property(nonatomic, copy) void(^dismissBackBlock)(void);

- (void)showInView:(UIView*)view;
- (void)dismiss;
- (void)scrollDismiss;
- (void)cancel;


@end

NS_ASSUME_NONNULL_END
