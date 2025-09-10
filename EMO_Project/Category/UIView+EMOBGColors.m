//
//  UIView+EMOBGColors.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "UIView+EMOBGColors.h"

#import <objc/runtime.h>

@implementation UIView (EMOBGColors)

+ (Class)layerClass {
    return [CAGradientLayer class];
}


+ (UIView *)az_gradientViewWithColors:(NSArray<UIColor *> *)colors locations:(NSArray<NSNumber *> *)locations startPoint:(CGPoint)startPoint endPoint:(CGPoint)endPoint {
    UIView *view = [[self alloc] init];
    [view az_setGradientBackgroundWithColors:colors locations:locations startPoint:startPoint endPoint:endPoint];
    return view;
}


- (void)az_backgroundWithHorizontalColors:(NSArray<UIColor *> *)colors
{
    NSMutableArray *colorsM = [NSMutableArray array];
    for (UIColor *color in colors) {
        [colorsM addObject:(__bridge id)color.CGColor];
    }
    self.az_colors = [colorsM copy];
    self.az_locations = nil;
    self.az_startPoint = CGPointZero;
    self.az_endPoint = CGPointMake(1, 0);
}

- (void)az_backgroundWithVerticalColors:(NSArray<UIColor *> *)colors
{
    NSMutableArray *colorsM = [NSMutableArray array];
    for (UIColor *color in colors) {
        [colorsM addObject:(__bridge id)color.CGColor];
    }
    self.az_colors = [colorsM copy];
    self.az_locations = nil;
    self.az_startPoint = CGPointZero;
    self.az_endPoint = CGPointMake(0, 1);
}

- (void)az_backgroundWithRankColors:(NSArray<UIColor *> *)colors{
    
    NSMutableArray *colorsM = [NSMutableArray array];
    for (UIColor *color in colors) {
        [colorsM addObject:(__bridge id)color.CGColor];
    }
    self.az_colors = [colorsM copy];
    self.az_locations = nil;
    self.az_startPoint = CGPointZero;
    self.az_endPoint = CGPointMake(0, 0.33);
    
}


- (void)az_setGradientBackgroundWithColors:(NSArray<UIColor *> *)colors locations:(NSArray<NSNumber *> *)locations startPoint:(CGPoint)startPoint endPoint:(CGPoint)endPoint {
    NSMutableArray *colorsM = [NSMutableArray array];
    for (UIColor *color in colors) {
        [colorsM addObject:(__bridge id)color.CGColor];
    }
    
    self.az_colors = [colorsM copy];
    self.az_locations = locations;
    self.az_startPoint = startPoint;
    self.az_endPoint = endPoint;
}

- (void)az_setMaskGradientBackgroundWithColors:(NSArray<UIColor *> *)colors locations:(NSArray<NSNumber *> *)locations startPoint:(CGPoint)startPoint endPoint:(CGPoint)endPoint {
    NSMutableArray *colorsM = [NSMutableArray array];
    for (UIColor *color in colors) {
        [colorsM addObject:(__bridge id)color.CGColor];
    }
    self.az_gradientLayer = [CAGradientLayer layer];
    self.az_gradientLayer.frame = self.bounds;
    
    self.az_colors = [colorsM copy];
    self.az_locations = locations;
    self.az_startPoint = startPoint;
    self.az_endPoint = endPoint;
}

#pragma mark- Getter&Setter

- (CAGradientLayer *)az_gradientLayer {
    return objc_getAssociatedObject(self, _cmd);
}

- (void)setAz_gradientLayer:(CAGradientLayer *)gradientLayer {
    objc_setAssociatedObject(self, @selector(az_gradientLayer), gradientLayer, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    self.layer.mask = self.az_gradientLayer;
}

- (NSArray *)az_colors {
    return objc_getAssociatedObject(self, _cmd);
}

- (void)setAz_colors:(NSArray *)colors {
    objc_setAssociatedObject(self, @selector(az_colors), colors, OBJC_ASSOCIATION_COPY_NONATOMIC);
    
    if (self.az_gradientLayer) {
        [self.az_gradientLayer setColors:self.az_colors];
    }else {
        if ([self.layer isKindOfClass:[CAGradientLayer class]]) {
            [((CAGradientLayer *)self.layer) setColors:self.az_colors];
        }
    }
}

- (NSArray<NSNumber *> *)az_locations {
    return objc_getAssociatedObject(self, _cmd);
}

- (void)setAz_locations:(NSArray<NSNumber *> *)locations {
    objc_setAssociatedObject(self, @selector(az_locations), locations, OBJC_ASSOCIATION_COPY_NONATOMIC);
    
    if (self.az_gradientLayer) {
        [self.az_gradientLayer setLocations:self.az_locations];
    }else {
        if ([self.layer isKindOfClass:[CAGradientLayer class]]) {
            [((CAGradientLayer *)self.layer) setLocations:self.az_locations];
        }
    }
}

- (CGPoint)az_startPoint {
    return [objc_getAssociatedObject(self, _cmd) CGPointValue];
}

- (void)setAz_startPoint:(CGPoint)startPoint {
    objc_setAssociatedObject(self, @selector(az_startPoint), [NSValue valueWithCGPoint:startPoint], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    if (self.az_gradientLayer) {
        [self.az_gradientLayer setStartPoint:self.az_startPoint];
    }else {
        if ([self.layer isKindOfClass:[CAGradientLayer class]]) {
            [((CAGradientLayer *)self.layer) setStartPoint:self.az_startPoint];
        }
    }
}

- (CGPoint)az_endPoint {
    return [objc_getAssociatedObject(self, _cmd) CGPointValue];
}

- (void)setAz_endPoint:(CGPoint)endPoint {
    objc_setAssociatedObject(self, @selector(az_endPoint), [NSValue valueWithCGPoint:endPoint], OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    
    if (self.az_gradientLayer) {
        [self.az_gradientLayer setEndPoint:self.az_endPoint];
    }else {
        if ([self.layer isKindOfClass:[CAGradientLayer class]]) {
            [((CAGradientLayer *)self.layer) setEndPoint:self.az_endPoint];
        }
    }
}





@end
