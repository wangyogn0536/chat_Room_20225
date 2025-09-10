//
//  NSString+EMOString.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "NSString+EMOString.h"

@implementation NSString (EMOString)

- (NSString *)stringByAdding{
    
    
    return [self stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];;
}

+ (NSMutableAttributedString *)attributed:(NSString *)string color:(UIColor *)color font:(UIFont *)font{
    
    NSDictionary *dict = @{
        NSForegroundColorAttributeName:color,
        NSFontAttributeName:font
    };
    NSMutableAttributedString *mstr = [[NSMutableAttributedString alloc] initWithString:string attributes:dict];
    return mstr;
}

- (NSMutableAttributedString *)attributed:(NSString *)string color:(UIColor *)color{
    NSMutableAttributedString *mstr = [[NSMutableAttributedString alloc] initWithString:self];
    NSRange range = [self rangeOfString:string options:NSCaseInsensitiveSearch];
    if (range.location != NSNotFound) {
        [mstr addAttribute:NSForegroundColorAttributeName value:color range:range];
    }
    return mstr;
}

- (CGFloat)widthWithFont:(UIFont *)font lineSpace:(CGFloat)lineSpace size:(CGSize)size {
    NSMutableDictionary *dic = [NSMutableDictionary dictionaryWithCapacity:0];
    [dic setObject:font forKey:NSFontAttributeName];
    if (lineSpace > 0) {
        NSMutableParagraphStyle *para = [[NSMutableParagraphStyle alloc] init];
        [para setLineSpacing:lineSpace];
        [dic setObject:para forKey:NSParagraphStyleAttributeName];
    }
    CGRect rect = [self boundingRectWithSize:size options:NSStringDrawingUsesLineFragmentOrigin | NSStringDrawingUsesFontLeading attributes:dic context:nil];
    //此处要使用ceil函数 大于或等于的最小整数
    CGFloat width = ceil(CGRectGetWidth(rect));

    return width;
}


- (NSString *)stringByTrimmingLeftCharactersInSet:(NSCharacterSet *)characterSet {
    
    NSUInteger location = 0;

    NSUInteger length = [self length];

    unichar charBuffer[length];

    [self getCharacters:charBuffer range:NSMakeRange(0, length)];

    for (NSInteger i = 0; i < length; i++) {
        if (![characterSet characterIsMember:charBuffer[i]]) {
            location = i;
            break;
        }
    }

    return [self substringWithRange:NSMakeRange(location, length - location)];

}

+ (NSString *)hidePartWithStr:(NSString *)Str holderSingleStr:(NSString *)holderSingleStr location:(NSInteger)location length:(NSInteger)length
{
    NSString *hideNumStr = Str;
    NSString *placeHolderStr=[NSString string];
    if (Str)//判断非空
    {
        for (int i=0; i<length; i++)
        {
            placeHolderStr = [placeHolderStr stringByAppendingString:holderSingleStr];
        }
        hideNumStr =[Str stringByReplacingCharactersInRange:NSMakeRange(location, length) withString:placeHolderStr];
    }
    return hideNumStr;
}
+(NSInteger)stringLengthOfEmojiString:(NSString *)string
{
    __block NSInteger stringLength = 0;
    
    [string enumerateSubstringsInRange:NSMakeRange(0, [string length])
                               options:NSStringEnumerationByComposedCharacterSequences
                            usingBlock:^(NSString *substring, NSRange substringRange, NSRange enclosingRange, BOOL *stop)
     {
         const unichar hs = [substring characterAtIndex:0];
         if (0xd800 <= hs && hs <= 0xdbff)
         {
             if (substring.length > 1)
             {
                 const unichar ls = [substring characterAtIndex:1];
                 const int uc = ((hs - 0xd800) * 0x400) + (ls - 0xdc00) + 0x10000;
                 if (0x1d000 <= uc && uc <= 0x1f77f)
                 {
                     stringLength += 1;
                 }
                 else
                 {
                     stringLength += 1;
                 }
             }
             else
             {
                 stringLength += 1;
             }
         } else if (substring.length > 1)
         {
             const unichar ls = [substring characterAtIndex:1];
             if (ls == 0x20e3)
             {
                 stringLength += 1;
             }
             else
             {
                 stringLength += 1;
             }
         } else {
             if (0x2100 <= hs && hs <= 0x27ff)
             {
                 stringLength += 1;
             }
             else if (0x2B05 <= hs && hs <= 0x2b07)
             {
                 stringLength += 1;
             }
             else if (0x2934 <= hs && hs <= 0x2935)
             {
                 stringLength += 1;
             }
             else if (0x3297 <= hs && hs <= 0x3299)
             {
                 stringLength += 1;
             }
             else if (hs == 0xa9 || hs == 0xae || hs == 0x303d || hs == 0x3030 || hs == 0x2b55 || hs == 0x2b1c || hs == 0x2b1b || hs == 0x2b50)
             {
                 stringLength += 1;
             }
             else
             {
                 stringLength += 1;
             }
         }
     }];
    
    return stringLength;
}

/**
 裁剪带表情的字符串
 
 @param string 字符串
 @param limit 字数限制
 @return 裁剪后的字符串
 */
+ (NSString *)clipEmojiString:(NSString *)string ByLimit:(NSUInteger)limit {
    NSRegularExpression *regex = [NSRegularExpression regularExpressionWithPattern:@"[^\\u0020-\\u007E\\u00A0-\\u00BE\\u2E80-\\uA4CF\\uF900-\\uFAFF\\uFE30-\\uFE4F\\uFF00-\\uFFEF\\u0080-\\u009F\\u2000-\\u201f\r\n]"options:NSRegularExpressionCaseInsensitive error:nil];
    NSArray *array = [regex matchesInString:string options:0 range:NSMakeRange(0, string.length)];
    if (array.count) {
        NSRange range;
        NSInteger count = 0;
        for (NSUInteger index = 0; index < string.length; index += range.length) {
            range = [string rangeOfComposedCharacterSequenceAtIndex:index];
            if (++count == limit + 1) {
                string = [string substringToIndex:range.location];
                break;
            }
        }
    }else{
        if (string.length > limit) {
            string = [string substringToIndex:limit];
        }
    }
    return string;
}
@end
