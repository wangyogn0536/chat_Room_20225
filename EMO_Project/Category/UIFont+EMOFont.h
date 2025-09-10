//
//  UIFont+EMOFont.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIFont (EMOFont)

+ (UIFont *)fontWithRegular_size:(CGFloat)size;
+ (UIFont *)fontWithMedium_size:(CGFloat)size;
+ (UIFont *)fontWithSemibold_size:(CGFloat)size;
+ (UIFont *)fontWithLight_size:(CGFloat)size;

@end

NS_ASSUME_NONNULL_END
