//
//  NSString+String.h
//  Alpaca
//
//  Created by HC101 on 2020/12/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSString (String)

- (NSString *)stringByAdding;

- (CGFloat)widthWithFont:(UIFont *)font lineSpace:(CGFloat)lineSpace size:(CGSize)size;

// 包含数字和字母
- (BOOL)judgePassWordLegal;

- (NSString *)deletexxhCode;

+ (NSString *)stringTojson:(id)temps;

- (NSString*)clearSpecialChar;

+ (NSString *)getDateDisplayString:(NSDate *)date;

- (BOOL)isEmptyCharacters;
/**
 是否为身份证号码(15或18位)
 */
- (BOOL)isIdentifyCardNumber;


/// 是否整除
- (BOOL)judgeStr:(NSString *)str1 with:(NSString *)str2;


/// ID 显示
/// @param state 是否为靓号 1 是 0否
/// @param userID user ID
/// @param number 靓号 ID
+ (NSString *)userState:(NSInteger)state userID:(NSString *)userID number:(NSString *)number;

/// 富文本
/// @param title 文字
/// @param color 颜色
/// @param font 字号
+ (NSMutableAttributedString *)content:(NSString *)title color:(NSString *)color font:(UIFont *)font;

/**
 * 获取当前时间的时间戳
 */
+ (NSString *)getCurrentTimeStamp;

+ (CGFloat)getTextWidth:(NSString *)text font:(UIFont *)font;
/**
 *  获取一段文字在屏幕中显示的宽和高
 *
 *  @param text 文字内容
 *  @param font 文字字体
 *
 *  @return 文字显示尺寸
 */
+(CGSize)getTextSize:(NSString *)text font:(UIFont *)font;

/**
 *  获取一段文字在屏幕中显示的宽和高
 *
 *  @param text 文字内容
 *  @param font 文字字体
 *  @param maxWidth 文字最大宽度
 *  @param maxHeight 文字最大高度
 *
 *  @return 文字显示尺寸
 */
+ (CGSize)getTextSize:(NSString *)text font:(UIFont *)font maxWidth:(float)maxWidth maxHeight:(float)maxHeight;

@end

NS_ASSUME_NONNULL_END
