//
//  UIFont+EMOFont.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "UIFont+EMOFont.h"

@implementation UIFont (EMOFont)

+ (UIFont *)fontWithRegular_size:(CGFloat)size {
    UIFont *font = [UIFont fontWithName:@"PingFangSC-Regular" size:size];
    if (font == nil) {
        font = [UIFont systemFontOfSize:size];
    }
    return font;
}
+ (UIFont *)fontWithMedium_size:(CGFloat)size {
    UIFont *font = [UIFont fontWithName:@"PingFangSC-Medium" size:size];
    if (font == nil) {
        font = [UIFont systemFontOfSize:size];
    }
    return font;
}
+ (UIFont *)fontWithSemibold_size:(CGFloat)size {
    UIFont *font = [UIFont fontWithName:@"PingFangSC-Semibold" size:size];
    if (font == nil) {
        font = [UIFont systemFontOfSize:size];
    }
    return font;
}

+ (UIFont *)fontWithLight_size:(CGFloat)size{
    UIFont *font = [UIFont fontWithName:@"PingFangSC-Light" size:size];
    if (font == nil) {
        font = [UIFont systemFontOfSize:size];
    }
    return font;
}

+ (UIFont *)fontWithDINProMedium_size:(CGFloat)size{
    UIFont *font = [UIFont fontWithName:@"DINPro-Medium" size:size];
    if (font == nil) {
        font = [UIFont systemFontOfSize:size];
    }
    return font;
}

+ (UIFont *)fontWithDINProBold_size:(CGFloat)size{
    UIFont *font = [UIFont fontWithName:@"DINPro-Bold" size:size];
    if (font == nil) {
        font = [UIFont systemFontOfSize:size];
    }
    return font;
}

+ (UIFont *)fontWithDINBoldItalic_size:(CGFloat)size{
    UIFont *font = [UIFont fontWithName:@"DIN-BoldItalic" size:size];
    if (font == nil) {
        font = [UIFont systemFontOfSize:size];
    }
    return font;
}


@end
