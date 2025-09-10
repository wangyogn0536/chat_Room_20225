//
//  UIView+EMOView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "UIView+EMOView.h"
#import <objc/runtime.h>

static NSString * const EMOCornerPositionKey = @"EMOCornerPositionKey";
static NSString * const EMOCornerRadiusKey = @"EMOCornerRadiusKey";

static const char *tapGestureKey = "tapGestureKey";
static const char *tapGestureBlockKey = "tapGestureBlockKey";

@implementation UIView (EMOView)
- (CGFloat)left {
    return self.frame.origin.x;
}


- (void)setLeft:(CGFloat)x {
    CGRect frame = self.frame;
    frame.origin.x = x;
    self.frame = frame;
}


- (CGFloat)top {
    return self.frame.origin.y;
}


- (void)setTop:(CGFloat)y {
    CGRect frame = self.frame;
    frame.origin.y = y;
    self.frame = frame;
}


- (CGFloat)right {
    return self.frame.origin.x + self.frame.size.width;
}


- (void)setRight:(CGFloat)right {
    CGRect frame = self.frame;
    frame.origin.x = right - frame.size.width;
    self.frame = frame;
}


- (CGFloat)bottom {
    return self.frame.origin.y + self.frame.size.height;
}


- (void)setBottom:(CGFloat)bottom {
    CGRect frame = self.frame;
    frame.origin.y = bottom - frame.size.height;
    self.frame = frame;
}


- (CGFloat)centerX {
    return self.center.x;
}


- (void)setCenterX:(CGFloat)centerX {
    self.center = CGPointMake(centerX, self.center.y);
}


- (CGFloat)centerY {
    return self.center.y;
}


- (void)setCenterY:(CGFloat)centerY {
    self.center = CGPointMake(self.center.x, centerY);
}


- (CGFloat)width {
    return self.frame.size.width;
}


- (void)setWidth:(CGFloat)width {
    CGRect frame = self.frame;
    frame.size.width = width;
    self.frame = frame;
}


- (CGFloat)height {
    return self.frame.size.height;
}


- (void)setHeight:(CGFloat)height {
    CGRect frame = self.frame;
    frame.size.height = height;
    self.frame = frame;
}


- (CGFloat)screenX {
    CGFloat x = 0.0f;
    for (UIView* view = self; view; view = view.superview) {
        x += view.left;
    }
    return x;
}


- (CGFloat)screenY {
    CGFloat y = 0.0f;
    for (UIView* view = self; view; view = view.superview) {
        y += view.top;
    }
    return y;
}


- (CGFloat)screenViewX {
    CGFloat x = 0.0f;
    for (UIView* view = self; view; view = view.superview) {
        x += view.left;
        
        if ([view isKindOfClass:[UIScrollView class]]) {
            UIScrollView* scrollView = (UIScrollView*)view;
            x -= scrollView.contentOffset.x;
        }
    }
    
    return x;
}


- (CGFloat)screenViewY {
    CGFloat y = 0;
    for (UIView* view = self; view; view = view.superview) {
        y += view.top;
        
        if ([view isKindOfClass:[UIScrollView class]]) {
            UIScrollView* scrollView = (UIScrollView*)view;
            y -= scrollView.contentOffset.y;
        }
    }
    return y;
}


- (CGRect)screenFrame {
    return CGRectMake(self.screenViewX, self.screenViewY, self.width, self.height);
}


- (CGPoint)origin {
    return self.frame.origin;
}


- (void)setOrigin:(CGPoint)origin {
    CGRect frame = self.frame;
    frame.origin = origin;
    self.frame = frame;
}


- (CGSize)size {
    return self.frame.size;
}


- (void)setSize:(CGSize)size {
    CGRect frame = self.frame;
    frame.size = size;
    self.frame = frame;
}


- (CGFloat)orientationWidth {
    return UIInterfaceOrientationIsLandscape([UIApplication sharedApplication].statusBarOrientation)
    ? self.height : self.width;
}


- (CGFloat)orientationHeight {
    return UIInterfaceOrientationIsLandscape([UIApplication sharedApplication].statusBarOrientation)
    ? self.width : self.height;
}


- (CGPoint)offsetFromView:(UIView*)otherView {
    CGFloat x = 0.0f, y = 0.0f;
    for (UIView* view = self; view && view != otherView; view = view.superview) {
        x += view.left;
        y += view.top;
    }
    return CGPointMake(x, y);
}


- (void)addTarget:(id)target action:(SEL)action{
    UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc]initWithTarget:target action:action];
    [self addGestureRecognizer:tap];
}

- (void)cornerRadius:(EMOCornerRadius)corners radius:(CGFloat)radius
{
    if (corners == EMOCornerRadiusAll) {
        self.layer.masksToBounds = YES;
        self.layer.cornerRadius = radius;
    }else if (corners == EMOCornerRadiusTop) {
        [self el_setCornerOnTopWithRadius:radius];
    }else if (corners == EMOCornerRadiusLeft) {
        [self el_setCornerOnLeftWithRadius:radius];
    }else if (corners == EMOCornerRadiusRight) {
        [self el_setCornerOnRightWithRadius:radius];
    }else if (corners == EMOCornerRadiusBottom) {
        [self el_setCornerOnBottomWithRadius:radius];
    }
    
}

- (void)cornerRadius:(EMOCornerRadius)corners radius:(CGFloat)radius borderWidth:(CGFloat)width borderColor:(UIColor *)color
{
    if (corners == EMOCornerRadiusAll) {
        self.layer.masksToBounds = YES;
        self.layer.cornerRadius = radius;
        self.layer.borderWidth = width;
        self.layer.borderColor = !color ? UIColor.clearColor.CGColor : color.CGColor;
    }
}



- (EMOCornerPosition)el_cornerPosition
{
    return [objc_getAssociatedObject(self, &EMOCornerPositionKey) integerValue];
}
- (void)setEl_cornerPosition:(EMOCornerPosition)el_cornerPosition
{
    objc_setAssociatedObject(self, &EMOCornerPositionKey, @(el_cornerPosition), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

//@dynamic el_cornerRadius;
- (CGFloat)el_cornerRadius
{
    return [objc_getAssociatedObject(self, &EMOCornerRadiusKey) floatValue];
}

- (void)setEl_cornerRadius:(CGFloat)el_cornerRadius
{
    objc_setAssociatedObject(self, &EMOCornerRadiusKey, @(el_cornerRadius), OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)maskCorners{
    if (self.el_cornerRadius > 0) {
        
        UIBezierPath *maskPath;
        switch (self.el_cornerPosition) {
            case EMOCornerPositionTop:
                maskPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds
                                                 byRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight)
                                                       cornerRadii:CGSizeMake(self.el_cornerRadius, self.el_cornerRadius)];
                break;
            case EMOCornerPositionLeft:
                maskPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds
                                                 byRoundingCorners:(UIRectCornerTopLeft | UIRectCornerBottomLeft)
                                                       cornerRadii:CGSizeMake(self.el_cornerRadius, self.el_cornerRadius)];
                break;
            case EMOCornerPositionBottom:
                maskPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds
                                                 byRoundingCorners:(UIRectCornerBottomLeft | UIRectCornerBottomRight)
                                                       cornerRadii:CGSizeMake(self.el_cornerRadius, self.el_cornerRadius)];
                break;
            case EMOCornerPositionRight:
                maskPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds
                                                 byRoundingCorners:(UIRectCornerTopRight | UIRectCornerBottomRight)
                                                       cornerRadii:CGSizeMake(self.el_cornerRadius, self.el_cornerRadius)];
                break;
            case EMOCornerPositionAll:
                maskPath = [UIBezierPath bezierPathWithRoundedRect:self.bounds
                                                 byRoundingCorners:UIRectCornerAllCorners
                                                       cornerRadii:CGSizeMake(self.el_cornerRadius, self.el_cornerRadius)];
                break;
        }
        CAShapeLayer *maskLayer = [[CAShapeLayer alloc] init];
        maskLayer.frame = self.bounds;
        maskLayer.path = maskPath.CGPath;
        maskLayer.contentsScale = [UIScreen mainScreen].scale;
        //        self.layer.contentsScale = [UIScreen mainScreen].scale;
        self.layer.mask = maskLayer;
    }
}

- (void)el_setCornerOnTopWithRadius:(CGFloat)radius
{
    self.el_cornerPosition = EMOCornerPositionTop;
    self.el_cornerRadius = radius;
    [self maskCorners];
}

- (void)el_setCornerOnLeftWithRadius:(CGFloat)radius
{
    self.el_cornerPosition = EMOCornerPositionLeft;
    self.el_cornerRadius = radius;
    [self maskCorners];
}

- (void)el_setCornerOnBottomWithRadius:(CGFloat)radius
{
    self.el_cornerPosition = EMOCornerPositionBottom;
    self.el_cornerRadius = radius;
    [self maskCorners];
}

- (void)el_setCornerOnRightWithRadius:(CGFloat)radius
{
    self.el_cornerPosition = EMOCornerPositionRight;
    self.el_cornerRadius = radius;
    [self maskCorners];
}

- (void)el_setAllCornerWithCornerRadius:(CGFloat)radius
{
    self.el_cornerPosition = EMOCornerPositionAll;
    self.el_cornerRadius = radius;
    [self maskCorners];
}

- (void)el_setNoneCorner
{
    self.layer.mask = nil;
}
- (ARTapGestureBlock)tapBlockAction {
  return objc_getAssociatedObject(self,
                                  tapGestureBlockKey);
}

- (void)setTapBlockAction:(ARTapGestureBlock)tapBlockAction {
  objc_setAssociatedObject(self,
                           tapGestureBlockKey,
                           tapBlockAction,
                           OBJC_ASSOCIATION_COPY_NONATOMIC);
}

- (void)addTapGestureWithAction:(ARTapGestureBlock)block {
  if ([self isUserInteractionEnabled] == NO) {
    [self setUserInteractionEnabled:YES];
  }
  UITapGestureRecognizer *tap = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(blockTap)];
  [self addGestureRecognizer:tap];
  [self setTapBlockAction:block];
  
  objc_setAssociatedObject(self,
                           tapGestureKey,
                           tap,
                           OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

- (void)blockTap {
  self.tapBlockAction(objc_getAssociatedObject(self, tapGestureKey));
}



@end
