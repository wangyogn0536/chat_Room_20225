//
//  EMOBaseAlertView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOBaseAlertView.h"



@interface EMOBaseAlertView ()

@property (nonatomic, assign) CGFloat defaultOpacity;

@property (nonatomic, assign) CATransform3D defaultTransform;

@property (nonatomic, strong) UIControl * mask;

@property (nonatomic, assign) BOOL visible;

@end


@implementation EMOBaseAlertView

#pragma mark - Init Method
- (void)initialize
{
    self.animationDuration = EMOActionViewAnimationDuration;
    self.animationOptions = UIViewAnimationOptionCurveEaseInOut;
    self.actionAnimations = EMOActionViewAnimationActionSheet;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self initialize];
    }
    return self;
}

#pragma mark - Override Method
- (UIControl *)mask
{
    if (!_mask) {
        _mask = [[UIControl alloc]initWithFrame:CGRectZero];
        _mask.backgroundColor = [UIColor blackColor];
        _mask.autoresizingMask = (UIViewAutoresizingFlexibleWidth |
                                  UIViewAutoresizingFlexibleHeight);
        [_mask addTarget:self
                  action:@selector(cancel)
        forControlEvents:UIControlEventTouchUpInside];
    }
    return _mask;
}

#pragma mark - Action Method

- (void)cancel
{
    if (_didTapMaskHandler) {
        _didTapMaskHandler();
    }
    
    if (_tapMaskDismiss) {
        [self dismiss];
    }
}

#pragma mark - Public Method

- (void)showInView:(UIView *)view
{
    if (self.isVisible) {
        if (view == self.superview) {
            return;
        }
    }
    
    [self showInView:view beginForAction:_actionAnimations];
    
    [UIView animateWithDuration:_animationDuration
                          delay:_delay
                        options:_animationOptions
                     animations:[self showInView:view animationsForAction:_actionAnimations]
                     completion:[self showInView:view completionForAction:_actionAnimations]];
    
}

- (void)dismiss
{
    [UIView animateWithDuration:_animationDuration
                          delay:_delay
                        options:_animationOptions
                     animations:[self dismissAnimationsForAction:_actionAnimations]
                     completion:[self dismissCompletionForAction:_actionAnimations]];
    
    if (self.dismissBackBlock) {
        self.dismissBackBlock();
    }
}

- (void)scrollDismiss{
    [UIView animateWithDuration:_animationDuration
                          delay:_delay
                        options:_animationOptions
                     animations:[self dismissAnimationsForAction:_actionAnimations]
                     completion:[self dismissCompletionForAction:_actionAnimations]];
}

#pragma mark - Private Method

- (void)showInView:(UIView *)view beginForAction:(EMOActionViewAnimations)actionAnimations
{
    UIView * containerView = [self viewForShowIn:view];
    self.mask.size = containerView.size;
    if (actionAnimations == EMOActionViewAnimationActionSheet) {
        self.autoresizingMask = (UIViewAutoresizingFlexibleTopMargin |
                                 UIViewAutoresizingFlexibleWidth);
        self.defaultOpacity = self.layer.opacity;
        self.defaultTransform = self.layer.transform;
        CGFloat delta = containerView.bottom - self.top;
        CATransform3D transform = CATransform3DTranslate(self.defaultTransform, 0.0, delta, 0.0);
        self.layer.transform = transform;
        self.mask.alpha = EMOActionViewMaskDismissAlpha;
    } else if (actionAnimations == EMOActionViewAnimationAlert) {
        self.autoresizingMask = (UIViewAutoresizingFlexibleLeftMargin |
                                 UIViewAutoresizingFlexibleTopMargin |
                                 UIViewAutoresizingFlexibleRightMargin |
                                 UIViewAutoresizingFlexibleBottomMargin);
        self.defaultOpacity = self.layer.opacity;
        self.defaultTransform = self.layer.transform;
        CGFloat opacity = self.defaultOpacity * 0.5;
        CATransform3D transform = CATransform3DScale(self.defaultTransform, 1.1, 1.1, 1.0);
        self.layer.opacity = opacity;
        self.layer.transform = transform;
        self.mask.alpha = EMOActionViewMaskDismissAlpha;
    } else if (actionAnimations == EMOActionViewAnimationClearAlert) {
        self.autoresizingMask = (UIViewAutoresizingFlexibleLeftMargin |
                                 UIViewAutoresizingFlexibleTopMargin |
                                 UIViewAutoresizingFlexibleRightMargin |
                                 UIViewAutoresizingFlexibleBottomMargin);
        self.defaultTransform = self.layer.transform;
        self.mask.alpha = EMOActionViewMaskDismissAlpha;
    }
    [containerView addSubview:self.mask];
    [containerView addSubview:self];
}

- (void (^)(void))showInView:(UIView *)view animationsForAction:(EMOActionViewAnimations)actionsAnimations
{
    void(^animations)(void) = NULL;
    if (actionsAnimations == EMOActionViewAnimationActionSheet) {
        animations = ^(void) {
            CATransform3D transform = self.defaultTransform;
            self.layer.transform = transform;
            self.mask.alpha = EMOActionViewMaskShowAlpha;
        };
    } else if (actionsAnimations == EMOActionViewAnimationAlert) {
        animations = ^(void) {
            CGFloat opacity = self.defaultOpacity * 1.0;
            CATransform3D transform = CATransform3DScale(self.defaultTransform, 1.0, 1.0, 1.0);
            self.layer.opacity = opacity;
            self.layer.transform = transform;
            self.mask.alpha = EMOActionViewMaskShowAlpha;
        };
    }else if (actionsAnimations == EMOActionViewAnimationClearAlert) {
        animations = ^(void) {
            self.mask.alpha = EMOActionViewMaskShowAlpha;
        };
    }
    return animations;
}

- (void(^)(BOOL finished))showInView:(UIView*)view completionForAction:(EMOActionViewAnimations)actionAnimations
{
    void(^completion)(BOOL finished) = NULL;
    if (actionAnimations == EMOActionViewAnimationActionSheet) {
        completion = ^(BOOL finished) {
            self.layer.opacity = self.defaultOpacity;
            self.layer.transform = self.defaultTransform;
            self.visible = YES;
        };
    } else if (actionAnimations == EMOActionViewAnimationAlert) {
        completion = ^(BOOL finished) {
            self.layer.opacity = self.defaultOpacity;
            self.layer.transform = self.defaultTransform;
            self.visible = YES;
        };
    } else if (actionAnimations == EMOActionViewAnimationClearAlert) {
        completion = ^(BOOL finished) {
            self.visible = YES;
        };
    }
    return completion;
}

- (void(^)(void))dismissAnimationsForAction:(EMOActionViewAnimations)actionAnimations
{
    void(^animations)(void) = NULL;
    if (actionAnimations == EMOActionViewAnimationActionSheet) {
        animations = ^(void) {
            UIView * containerView = self.superview;
            CGFloat delta = containerView.bottom - self.top;
            CATransform3D transform = CATransform3DTranslate(self.defaultTransform, 0.0, delta, 0.0);
            self.layer.transform = transform;
            self.mask.alpha = EMOActionViewMaskDismissAlpha;
        };
    } else if (actionAnimations == EMOActionViewAnimationAlert) {
        animations = ^(void){
            CGFloat opacity = self.defaultOpacity * 0.0;
            CATransform3D transform = CATransform3DScale(self.defaultTransform, 0.6, 0.6, 1.0);
            self.layer.opacity = opacity;
            self.layer.transform = transform;
            self.mask.alpha = EMOActionViewMaskDismissAlpha;
        };
    } else if (actionAnimations == EMOActionViewAnimationClearAlert) {
        animations = ^(void){
            self.mask.alpha = EMOActionViewMaskDismissAlpha;
        };
    }
    return animations;
}

- (void(^)(BOOL finished))dismissCompletionForAction:(EMOActionViewAnimations)actionAnimations
{
    void(^completion)(BOOL finished) = NULL;
    if (actionAnimations == EMOActionViewAnimationActionSheet) {
        completion = ^(BOOL finished) {
            [self.mask removeFromSuperview];
            [self removeFromSuperview];
            self.layer.opacity = self.defaultOpacity;
            self.layer.transform = self.defaultTransform;
            self.visible = NO;
        };
    }else if (actionAnimations == EMOActionViewAnimationAlert) {
        completion = ^ (BOOL finished) {
            [self.mask removeFromSuperview];
            [self removeFromSuperview];
            self.layer.opacity = self.defaultOpacity;
            self.layer.transform = self.defaultTransform;
            self.visible = NO;
        };
    }else if (actionAnimations == EMOActionViewAnimationClearAlert) {
        completion = ^ (BOOL finished) {
            [self.mask removeFromSuperview];
            [self removeFromSuperview];
            self.visible = NO;
        };
    }
    return completion;
}

- (UIView*)viewForShowIn:(UIView*)view
{
    if (!self.showInView) {
        UIWindow * window = view.window;
        return window ? window :[UIApplication sharedApplication].keyWindow;
    }
    return view;
}

@end
