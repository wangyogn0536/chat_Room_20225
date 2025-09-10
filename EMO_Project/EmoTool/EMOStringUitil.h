//
//  EMOStringUitil.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOStringUitil : NSObject

+ (BOOL)stringIsNull:(NSString *)string;

+ (BOOL)stringIsNullOrZero:(NSString *)string;

+ (BOOL)stringToBool:(NSString*)sourceString;

+ (NSInteger)stringToInt:(NSString*)sourceString;

+ (CGFloat)stringToFloat:(NSString*)sourceString;

+ (double)stringToDouble:(NSString*)sourceString;

+ (NSString *)boolToString:(BOOL)boolValue;

+ (NSString *)intToString:(NSInteger)intValue;

+ (NSString *)floatToString:(CGFloat)floatValue;

+ (NSString *)doubleToString:(double)doubleValue;

+ (NSRange)stringRange:(NSString *)string;

@end

NS_ASSUME_NONNULL_END
