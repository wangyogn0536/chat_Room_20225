//
//  NSDate+Time.m
//  Alpaca
//
//  Created by HC101 on 2021/1/1.
//

#import "NSDate+Time.h"

#import "HHDateFormatter.h"
#import "HHCalender.h"

@implementation NSDate (Time)

/** 得到当前时间相对1970时间的字符串，精度到毫秒，返回13位长度字符串*/

+ (NSString *)ac_getCurrentTimeStringToMilliSecond {
    double currentTime =  [[NSDate date] timeIntervalSince1970];
    NSString *strTime = [NSString stringWithFormat:@"%.0f",currentTime];
    return strTime;
}
+  (NSString *)NSTimeSpToNSDateString:(NSInteger)timeSp
{
    NSDate *confromTimesp = [NSDate dateWithTimeIntervalSince1970:timeSp];
    return  [self NSDateToDateString:confromTimesp];
}
#pragma mark NSDate转换成date字符串
+ (NSString *)NSDateToDateString:(NSDate *)date
{
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setTimeZone:[NSTimeZone timeZoneWithAbbreviation:@"UTC8"]];
    [formatter setDateFormat:kDEFAULT_DATE_TIME_FORMAT];
    NSString *string = [formatter stringFromDate:date];
    
    return string;
}

+(NSString *)getNowTimeStamp {

    NSDateFormatter *formatter = [[NSDateFormatter alloc] init] ;

    [formatter setDateStyle:NSDateFormatterMediumStyle];

    [formatter setTimeStyle:NSDateFormatterShortStyle];

    [formatter setDateFormat:@"YYYY-MM-dd HH:mm:ss"]; // 设置想要的格式，hh与HH的区别:分别表示12小时制,24小时制

    //设置时区,这一点对时间的处理很重要

    NSTimeZone* timeZone = [NSTimeZone timeZoneWithName:@"Asia/Shanghai"];

    [formatter setTimeZone:timeZone];

    NSDate *dateNow = [NSDate date];

    NSString *timeStamp = [NSString stringWithFormat:@"%ld", (long)[dateNow timeIntervalSince1970]];

    return timeStamp;

}



//+ (NSString *)getYearTimes:(long)time{
//    return [self getTimeFrom:DateState_Y times:time];
//}
//
//+ (NSString *)getMonthTimes:(long)time{
//    return [self getTimeFrom:DateState_M times:time];
//}
//
//+ (NSString *)getDayTimes:(long)time{
//    return [self getTimeFrom:DateState_D times:time];
//}

+ (NSDate *)timeToDate:(long)timestamp{
    NSTimeInterval tempMilli = timestamp;
    NSTimeInterval seconds = tempMilli;//这里的.0一定要加上，不然除下来的数据会被截断导致时间不一致
    return [NSDate dateWithTimeIntervalSince1970:seconds];
}

+ (NSString *)NSTimeSpToformateDate:(NSString *)dateString  {
   return   [NSDate  formateDate:dateString withFormate:kDEFAULT_DATE_TIME_FORMAT];
}
+ (NSString *)formateDate:(NSString *)dateString
             withFormate:(NSString *) formate{

   @try{
       
       //实例化一个NSDateFormatter对象
       NSDateFormatter *dateFormatter = [[NSDateFormatter alloc] init];
       [dateFormatter setTimeZone:[NSTimeZone timeZoneWithAbbreviation:@"UTC8"]];
       [dateFormatter setDateFormat:formate];

       NSDate * nowDate = [NSDate date];

       /////  将需要转换的时间转换成 NSDate 对象  JYMyPublishGrowupVC
       NSDate * needFormatDate = [dateFormatter dateFromString:dateString];
       /////  取当前时间和转换时间两个日期对象的时间间隔
       /////  这里的NSTimeInterval 并不是对象，是基本型，其实是double类型，是由c定义的:  typedef double NSTimeInterval;
       NSTimeInterval time = [nowDate timeIntervalSinceDate:needFormatDate];

       //// 再然后，把间隔的秒数折算成天数和小时数：
       NSString *dateStr = @"";

       if (time<=60) {  //// 1分钟以内的
           dateStr = @"刚刚";
       }else if(time<=60*60){  ////  一个小时以内的
           int mins = time/60;
           dateStr = [NSString stringWithFormat:@"%d分钟前",mins];
       }
       else if(time<=60*60*24)
       {   //// 在两天内的
           [dateFormatter setDateFormat:kDEFAULT_DATE_FORMAT];
           NSString * need_yMd = [dateFormatter stringFromDate:needFormatDate];
           NSString *now_yMd = [dateFormatter stringFromDate:nowDate];

           [dateFormatter setDateFormat:kDEFAULT_DATE_TIME_FORMAT6];
           if ([need_yMd isEqualToString:now_yMd])
           {
               //// 在同一天
               dateStr = [NSString stringWithFormat:@"今天 %@",[dateFormatter stringFromDate:needFormatDate]];
           }
           else
           {
               ////  昨天
               dateStr = [NSString stringWithFormat:@"昨天 %@",[dateFormatter stringFromDate:needFormatDate]];
           }
       }
       else
       {
           [dateFormatter setDateFormat:@"yyyy"];
           NSString * yearStr = [dateFormatter stringFromDate:needFormatDate];
           NSString *nowYear = [dateFormatter stringFromDate:nowDate];

           if ([yearStr isEqualToString:nowYear])
           {
               ////  在同一年
               [dateFormatter setDateFormat:kDEFAULT_DATE_TIME_FORMAT5];
               dateStr = [dateFormatter stringFromDate:needFormatDate];
           }
           else
           {
               [dateFormatter setDateFormat:kDEFAULT_DATE_TIME_FORMAT3];
               dateStr = [dateFormatter stringFromDate:needFormatDate];
           }
       }
       return dateStr;
   }
   @catch (NSException *exception) {
       return @"";
   }
}

#pragma mark时间转时间戳的方法
+(NSString *)NSDateStringTotimeSp:(NSString *)timeStr
                           format:(NSString*)format
{
    NSDate* date = [self NSStringToNSDate:timeStr format:format];
    //时间转时间戳的方法:
    NSString *timeSp = [NSString stringWithFormat:@"%.f",  [date timeIntervalSince1970]* 1000];
    //时间戳的值
    return timeSp;
}

+ (NSDate *)NSStringToNSDate:(NSString *)string  format:(NSString*)format
{
    //Fomat
    string = [string stringByReplacingOccurrencesOfString:@"/" withString:@"-"];
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    [formatter setTimeZone:[NSTimeZone timeZoneWithAbbreviation:@"UTC8"]];
    [formatter setDateFormat:format];
    NSDate *date = [formatter dateFromString:string];
    return date;
}
/// 是否是当天
+ (BOOL)checkTheDateIsTaday:(long long)secs{

    NSTimeInterval timeInterval = secs/1000;

    NSDate *messageDate = [NSDate dateWithTimeIntervalSince1970:timeInterval];

    BOOL isToday = [[NSCalendar currentCalendar] isDateInToday:messageDate];

    return isToday;
}



+ (NSDate *)timeStringToDate: (NSString *)timeString  {
    /** /// "Sat Dec 03 19:56:38 +0800 2016",根据回调的时间字符串制定不一样的日期格式 */
    NSString * formatterString = @"yyyy-MM-dd HH:mm:ss";
    /** DateFormatter, Calendar初始化比较消耗内存, 定义成单例 */
    [HHDateFormatter sharedFormatter].dateFormat = formatterString;
    /** 指定区域，真机一定要指定 */
//    [HHDateFormatter sharedFormatter].locale = [NSLocale localeWithLocaleIdentifier: @"en"];

    return [[HHDateFormatter sharedFormatter] dateFromString: timeString];
}

- (NSString *)dateToRequiredString {
    if ([[HHCalender sharedCalender] isDateInToday:self]) {
        //如果是今天
        int seconds = [[NSDate date] timeIntervalSinceDate:self];
        if (seconds < 60) {
            return @"刚刚";
        } else if (seconds < 60 * 60) {
            return [NSString stringWithFormat:@"%d分钟前", seconds / 60];
        } else {
            return [NSString stringWithFormat:@"%d小时前", seconds / 3600];
        }
    } else if ([[HHCalender sharedCalender] isDateInYesterday:self]) {
        //如果是昨天 10: 10
        [HHDateFormatter sharedFormatter].dateFormat = @"昨天 HH:mm";
        [HHDateFormatter sharedFormatter].locale =  [NSLocale localeWithLocaleIdentifier: @"en"];
        return [[HHDateFormatter sharedFormatter] stringFromDate:self];
    } else {
        //首先要取到今年是哪一年 2016
        //再取到当前的date是哪一年, 再做比较
        NSInteger thisYear = [[HHCalender sharedCalender] component:NSCalendarUnitYear fromDate: [NSDate date]];
        NSInteger dateYear = [[HHCalender sharedCalender] component:NSCalendarUnitYear fromDate: self];
        //是今年
        if (thisYear == dateYear) {
            [HHDateFormatter sharedFormatter].dateFormat = @"MM-dd HH:mm";
            [HHDateFormatter sharedFormatter].locale =  [NSLocale localeWithLocaleIdentifier: @"en"];
            return [[HHDateFormatter sharedFormatter] stringFromDate:self];
        }
        //往年
        else {
            [HHDateFormatter sharedFormatter].dateFormat = @"yyyy-MM-dd HH:mm";
            [HHDateFormatter sharedFormatter].locale =  [NSLocale localeWithLocaleIdentifier: @"en"];
            return [[HHDateFormatter sharedFormatter] stringFromDate:self];
        }
    }
}


+ (NSDateFormatter *)getDateFormatter {
    static NSDateFormatter *dateFormatter = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        dateFormatter = [[NSDateFormatter alloc] init];
    });
    return dateFormatter;
}

+ (NSString *)convertConversationTime:(long long)secs {
    NSString *timeText = nil;
    NSDate *messageDate = [NSDate dateWithTimeIntervalSince1970:secs];
    NSDateFormatter *formatter = [self getDateFormatter];
    [formatter setLocale:[[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"]];
    if ([self isSameYear:messageDate]) {
        if ([self isSameMonth:messageDate]) {
            NSInteger intervalDays = [self getIntervalDays:messageDate];
            if (intervalDays == 0) {
                NSString *formatStr = [self getDateFormatterString:messageDate];
                [formatter setDateFormat:formatStr];
                return timeText = [formatter stringFromDate:messageDate];
            } else if (intervalDays == 1) {
                return timeText = @"昨天";
            } else if (intervalDays < 7 && [self isCurrentWeek:messageDate]) {
                [formatter setDateFormat:@"eeee"];
                return timeText = [formatter stringFromDate:messageDate];
            } else {
                [formatter setDateFormat:@"M/d"];
                return timeText = [formatter stringFromDate:messageDate];
            }
        }
        [formatter setDateFormat:@"M/d"];
        return timeText = [formatter stringFromDate:messageDate];
    }
    [formatter setDateFormat:@"yyyy/M/d"];
    return timeText = [formatter stringFromDate:messageDate];
}

+ (NSString *)convertMessageTime:(long long)secs {
    NSString *timeText = nil;
    NSDate *messageDate = [NSDate dateWithTimeIntervalSince1970:secs];
    NSDateFormatter *formatter = [self getDateFormatter];
    [formatter setLocale:[[NSLocale alloc] initWithLocaleIdentifier:@"zh_CN"]];

    if ([self isSameYear:messageDate]) {
        if ([self isSameMonth:messageDate]) {
            NSInteger intervalDays = [self getIntervalDays:messageDate];
            NSString *formatStr = [self getDateFormatterString:messageDate];
            [formatter setDateFormat:formatStr];
            if (intervalDays == 0) {
                return timeText = [formatter stringFromDate:messageDate];
            } else if (intervalDays == 1) {
                return timeText = [NSString stringWithFormat:@"%@ %@", @"昨天", [formatter stringFromDate:messageDate]];
            } else if (intervalDays < 7 && [self isCurrentWeek:messageDate]) {
                [formatter setDateFormat:[NSString stringWithFormat:@"eeee %@", formatStr]];
                return timeText = [formatter stringFromDate:messageDate];
            } else {
                [formatter setDateFormat:[NSString stringWithFormat:@"%@ %@", @"M/d", [self getDateFormatterString:messageDate]]];
                return [formatter stringFromDate:messageDate];
            }
        }
        [formatter setDateFormat:[NSString stringWithFormat:@"%@ %@", @"M/d", [self getDateFormatterString:messageDate]]];
        return [formatter stringFromDate:messageDate];
    }
    return [self getMessageDate:messageDate dateFormat:formatter];
}


+ (NSString *)getMessageDate:(NSDate *)messageDate dateFormat:(NSDateFormatter *)formatter {
    [formatter setDateFormat:[NSString stringWithFormat:@"%@ %@",
                                                        @"yyyy/M/d",
                                                        [self getDateFormatterString:messageDate]]];
    return [formatter stringFromDate:messageDate];
}

+ (BOOL)isSameYear:(NSDate *)messageDate{
    NSDate *now = [NSDate date];
    NSDateFormatter *formatter = [self getDateFormatter];
    [formatter setDateFormat:@"yyyy"];
    NSInteger currentYear = [[formatter stringFromDate:now] integerValue];
    NSInteger msgYear = [[formatter stringFromDate:messageDate] integerValue];
    if (currentYear == msgYear) {
        return YES;
    }
    return NO;
}

+ (BOOL)isSameMonth:(NSDate *)messageDate{
    NSDate *now = [NSDate date];
    NSDateFormatter *formatter = [self getDateFormatter];
    [formatter setDateFormat:@"MM"];
    NSInteger currentMonth = [[formatter stringFromDate:now] integerValue];
    NSInteger msgMonth = [[formatter stringFromDate:messageDate] integerValue];
    if (currentMonth == msgMonth) {
        return YES;
    }
    return NO;
}

+ (BOOL)isCurrentWeek:(NSDate *)messageDate {
    NSCalendar *calendar = [NSCalendar currentCalendar];
    int unit = NSCalendarUnitWeekOfMonth | NSCalendarUnitMonth | NSCalendarUnitYear;
    NSDateComponents *nowCmps = [calendar components:unit fromDate:[NSDate date]];
    NSDateComponents *messageCmps = [calendar components:unit fromDate:messageDate];
    BOOL isCurrentWeek = (messageCmps.year == nowCmps.year) && (messageCmps.month == nowCmps.month) &&
                         (messageCmps.weekOfMonth == nowCmps.weekOfMonth);
    return isCurrentWeek;
}
+ (NSInteger)getIntervalDays:(NSDate *)messageDate{
    NSDate *now = [NSDate date];
    NSDateFormatter *formatter = [self getDateFormatter];
    [formatter setDateFormat:@"dd"];
    NSInteger currentDay = [[formatter stringFromDate:now] integerValue];
    NSInteger msgDay = [[formatter stringFromDate:messageDate] integerValue];
    return currentDay - msgDay;
}

+ (NSString *)getDateFormatterString:(NSDate *)messageDate {
    NSString *formatStringForHours =
        [NSDateFormatter dateFormatFromTemplate:@"j" options:0 locale:[NSLocale currentLocale]];
    NSRange containsA = [formatStringForHours rangeOfString:@"a"];
    BOOL hasAMPM = containsA.location != NSNotFound;
    NSString *formatStr = nil;
    if (hasAMPM) {
        formatStr = [self getFormatStringByMessageDate:messageDate];
    } else {
        formatStr = @"HH:mm";
    }
    return formatStr;
}
+ (NSString *)getFormatStringByMessageDate:(NSDate *)messageDate {
    NSString *formatStr = nil;
    if ([[self class] isBetweenFromHour:0 toHour:6 currentDate:messageDate]) {
        formatStr = @"凌晨 h:mm";
    } else if ([[self class] isBetweenFromHour:6 toHour:12 currentDate:messageDate]) {
        formatStr = @"上午 h:mm";
    } else if ([[self class] isBetweenFromHour:12 toHour:13 currentDate:messageDate]) {
        formatStr = @"中午 h:mm";
    } else if ([[self class] isBetweenFromHour:13 toHour:18 currentDate:messageDate]) {
        formatStr = @"下午 h:mm";
    } else {
        formatStr = @"晚上 h:mm";
    }
    return formatStr;
}

+ (BOOL)isBetweenFromHour:(NSInteger)fromHour toHour:(NSInteger)toHour currentDate:(NSDate *)currentDate {
    NSDate *date1 = [self getCustomDateWithHour:fromHour currentDate:currentDate];
    NSDate *date2 = [self getCustomDateWithHour:toHour currentDate:currentDate];
    if (([currentDate compare:date1] == NSOrderedDescending || [currentDate compare:date1] == NSOrderedSame) &&
        ([currentDate compare:date2] == NSOrderedAscending))
        return YES;
    return NO;
}

+ (NSDate *)getCustomDateWithHour:(NSInteger)hour currentDate:(NSDate *)currentDate {
    NSCalendar *currentCalendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    NSDateComponents *currentComps;
    NSInteger unitFlags = NSCalendarUnitYear | NSCalendarUnitMonth | NSCalendarUnitDay | NSCalendarUnitWeekday |
                          NSCalendarUnitHour | NSCalendarUnitMinute | NSCalendarUnitSecond;
    currentComps = [currentCalendar components:unitFlags fromDate:currentDate];
    //设置当天的某个点
    NSDateComponents *resultComps = [[NSDateComponents alloc] init];
    [resultComps setYear:[currentComps year]];
    [resultComps setMonth:[currentComps month]];
    [resultComps setDay:[currentComps day]];
    [resultComps setHour:hour];
    NSCalendar *resultCalendar = [[NSCalendar alloc] initWithCalendarIdentifier:NSCalendarIdentifierGregorian];
    return [resultCalendar dateFromComponents:resultComps];
}

@end
