//
//  NSString+String.m
//  Alpaca
//
//  Created by HC101 on 2020/12/26.
//

#import "NSString+String.h"

@implementation NSString (String)

- (NSString *)stringByAdding{
    return [self stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];;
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


- (BOOL)judgePassWordLegal{
    NSString * regex = @"^(?![0-9]+$)(?![a-zA-Z]+$)[0-9A-Za-z]{8,16}$";
    NSPredicate *pred = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", regex];
    return [pred evaluateWithObject:self];
}

- (NSString*)deletexxhCode
{
    NSString * extStr = @"xxh_";
    if (extStr.length > 0) {
        if ([self rangeOfString:extStr].location != NSNotFound) {
            return  [self stringByReplacingOccurrencesOfString:extStr withString:@""];
        }
    }
    return self;
}


+ (NSString *)stringTojson:(id)temps   //把字典和数组转换成json字符串
{
   NSData* jsonData = [NSJSONSerialization dataWithJSONObject:temps
                                                     options:NSJSONWritingPrettyPrinted error:nil];
   NSString *strs = [[NSString alloc] initWithData:jsonData
                                          encoding:NSUTF8StringEncoding];
   return strs;
}

//是否空或者空格字符串
- (BOOL)isEmptyCharacters
{
    NSMutableCharacterSet *set = [NSMutableCharacterSet whitespaceAndNewlineCharacterSet];
    NSString *lastText = [self stringByTrimmingCharactersInSet:set];
    return (lastText.length == 0);
}

- (NSString*)clearSpecialChar
{
    NSString * json = [self stringByReplacingOccurrencesOfString:@"\n" withString:@""];
    json = [json stringByReplacingOccurrencesOfString:@"\"" withString:@""];
    json = [json stringByReplacingOccurrencesOfString:@" " withString:@""];
    return json;
}

+ (NSString *)getDateDisplayString:(NSDate *)date
{
    NSCalendar *calendar = [NSCalendar currentCalendar];
    int unit = NSCalendarUnitDay | NSCalendarUnitMonth |  NSCalendarUnitYear ;
    NSDateComponents *nowCmps = [calendar components:unit fromDate:[NSDate date]];
    NSDateComponents *myCmps = [calendar components:unit fromDate:date];
    NSDateFormatter *dateFmt = [[NSDateFormatter alloc ] init ];
    NSDateComponents *comp =  [calendar components:NSCalendarUnitYear|NSCalendarUnitMonth|NSCalendarUnitDay|NSCalendarUnitWeekday fromDate:date];
    dateFmt.AMSymbol = @"上午";
    dateFmt.PMSymbol = @"下午";
    if (nowCmps.month == myCmps.month) {
        if (nowCmps.day==myCmps.day) {
            dateFmt.dateFormat = @"aaa HH:mm";
        } else if((nowCmps.day-myCmps.day)==1) {
            dateFmt.dateFormat = @"昨天 aaahh:mm";
        } else {
            if ((nowCmps.day-myCmps.day) <=7) {
                switch (comp.weekday) {
                    case 1:
                        dateFmt.dateFormat = @"星期日 aaahh:mm";
                        break;
                    case 2:
                        dateFmt.dateFormat = @"星期一 aaahh:mm";
                        break;
                    case 3:
                        dateFmt.dateFormat = @"星期二 aaahh:mm";
                        break;
                    case 4:
                        dateFmt.dateFormat = @"星期三 aaahh:mm";
                        break;
                    case 5:
                        dateFmt.dateFormat = @"星期四 aaahh:mm";
                        break;
                    case 6:
                        dateFmt.dateFormat = @"星期五 aaahh:mm";
                        break;
                    case 7:
                        dateFmt.dateFormat = @"星期六 aaahh:mm";
                        break;
                    default:
                        break;
                }
            }else {
                dateFmt.dateFormat = @"MM月dd日 aaahh:mm";
            }
        }
    }else if (nowCmps.year == myCmps.year){
        dateFmt.dateFormat = @"MM月dd日 aaahh:mm";
    }else{
        dateFmt.dateFormat = @"yyyy年MM月dd日 aaahh:mm";
    }
    return [dateFmt stringFromDate:date];
}


- (BOOL)isIdentifyCardNumber
{
    NSString *regex = @"^\\d{15}$|^\\d{18}$|^\\d{17}(\\d|X|x)$";
    NSPredicate *predicate = [NSPredicate predicateWithFormat:@"SELF MATCHES %@", regex];
    return [predicate evaluateWithObject:self];
}



- (BOOL)judgeStr:(NSString *)str1 with:(NSString *)str2 {
    int a = [str1 intValue];
    double s1 = [str2 doubleValue];
    int s2 = [str2 intValue];
    if (s1/a-s2/a>0) {
        return NO;
    }
    return YES;
}

+ (NSString *)userState:(NSInteger)state userID:(NSString *)userID number:(NSString *)number{
    if (state>0) {
        return number;
    }
    return userID;
}

+ (NSMutableAttributedString *)content:(NSString *)title color:(NSString *)color font:(UIFont *)font{
    
    NSDictionary *dict = @{
        NSForegroundColorAttributeName:FCOLOR(color),
        NSFontAttributeName:font
    };
    
    NSMutableAttributedString *attributedStr = [[NSMutableAttributedString alloc]initWithString:title attributes:dict];
    
    return attributedStr;
}

+ (NSString *)getCurrentTimeStamp {
    NSDate * date = [NSDate date];
    NSString *timeStr = [NSString stringWithFormat:@"%.0f", [date timeIntervalSince1970]];
    return timeStr;
}

+ (CGFloat )getTextWidth:(NSString *)text font:(UIFont *)font{
    return [self getTextSize:text font:font maxWidth:0 maxHeight:0].width;
}

+ (CGSize)getTextSize:(NSString *)text font:(UIFont *)font{
    return [self getTextSize:text font:font maxWidth:0 maxHeight:0];
}

+ (CGSize)getTextSize:(NSString *)text font:(UIFont *)font maxWidth:(float)maxWidth maxHeight:(float)maxHeight{
    CGSize maxSize = CGSizeMake(maxWidth == 0 ? MAXFLOAT : maxWidth,maxHeight == 0 ? MAXFLOAT : maxHeight);
    NSDictionary *attrs = @{NSFontAttributeName : font};
    return [text boundingRectWithSize:maxSize options:NSStringDrawingUsesLineFragmentOrigin attributes:attrs context:nil].size;
}


@end
