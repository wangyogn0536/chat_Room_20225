//
//  NSString+EMOString.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSString (EMOString)

- (NSString *)stringByAdding;

+ (NSMutableAttributedString *)attributed:(NSString *)string color:(UIColor *)color font:(UIFont *)font;

- (NSMutableAttributedString *)attributed:(NSString *)string color:(UIColor *)color;

- (CGFloat)widthWithFont:(UIFont *)font lineSpace:(CGFloat)lineSpace size:(CGSize)size;

// 去除首位字符串的空格
- (NSString *)stringByTrimmingLeftCharactersInSet:(NSCharacterSet *)characterSet;

+ (NSString *)hidePartWithStr:(NSString *)Str holderSingleStr:(NSString *)holderSingleStr location:(NSInteger)location length:(NSInteger)length;


+(NSInteger)stringLengthOfEmojiString:(NSString *)string;

/**
 裁剪带表情的字符串
 
 @param string 字符串
 @param limit 字数限制
 @return 裁剪后的字符串
 */
+ (NSString *)clipEmojiString:(NSString *)string ByLimit:(NSUInteger)limit;
@end

NS_ASSUME_NONNULL_END
