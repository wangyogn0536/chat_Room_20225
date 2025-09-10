//
//  EMOStringUitil.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import "EMOStringUitil.h"

@implementation EMOStringUitil

+ (BOOL)stringIsNullOrZero:(NSString *)string
{
    if (![string isKindOfClass:[NSString class]]) {
        return YES;
    }
    
    if (!string || [string isKindOfClass:[NSNull class]] || string.length == 0 || [string isEqualToString:@""]|| [string isEqualToString:@"0"] || [string isEqualToString:@"<null>"]) {
        return YES;
    }else{
        return NO;
    }
}
+ (BOOL)stringIsNull:(NSString *)string
{
    if (![string isKindOfClass:[NSString class]]) {
        return YES;
    }
    
    if (!string || [string isKindOfClass:[NSNull class]] || string.length == 0 || [string isEqualToString:@""] || [string isEqualToString:@"<null>"]|| [string isEqualToString:@"(null)"]) {
        return YES;
    }else{
        return NO;
    }
}

+ (BOOL)stringToBool:(NSString*)sourceString
{
    if ([self stringIsNull:sourceString]) {
        return NO;
    }else{
        return [sourceString boolValue];
    }
}

+ (NSInteger)stringToInt:(NSString*)sourceString
{
    if ([self stringIsNull:sourceString]) {
        return NSIntegerMax;
    }else{
        return [sourceString intValue];
    }
}

+ (CGFloat)stringToFloat:(NSString*)sourceString
{
    if ([self stringIsNull:sourceString]) {
        return CGFLOAT_MAX;
    }else{
        return [sourceString floatValue];
    }
}

+ (double)stringToDouble:(NSString*)sourceString
{
    if ([self stringIsNull:sourceString]) {
        return CGFLOAT_MAX;
    }else{
        return [sourceString doubleValue];
    }
}

+ (NSString *)boolToString:(BOOL)boolValue
{
    return [NSString stringWithFormat:@"%d",boolValue];
}

+ (NSString *)intToString:(NSInteger)intValue
{
    return [NSString stringWithFormat:@"%ld",(long)intValue];
}

+ (NSString *)floatToString:(CGFloat)floatValue
{
    return [NSString stringWithFormat:@"%f",floatValue];
}

+ (NSString *)doubleToString:(double)doubleValue
{
    return [NSString stringWithFormat:@"%lf",doubleValue];
}

+ (NSRange)stringRange:(NSString *)string
{
    if ([self stringIsNull:string]) {
        return NSMakeRange(NSNotFound, 0);
    }
    return NSMakeRange(0, string.length);
}

@end
