//
//  NSDate+Time.h
//  Alpaca
//
//  Created by HC101 on 2021/1/1.
//

#import <Foundation/Foundation.h>

#define kDEFAULT_DATE_TIME_FORMAT (@"yyyy-MM-dd HH:mm:ss")
#define kDEFAULT_DATE_TIME_FORMAT2 (@"yyyyMMddHHmmss")   //时间格式2
#define kDEFAULT_DATE_TIME_FORMAT3 (@"yyyy-MM-dd HH:mm")   //时间格式3

#define kDEFAULT_DATE_TIME_FORMAT14 (@"yyyy/MM/dd HH:mm")

#define kDEFAULT_DATE_TIME_FORMAT15 (@"yyyy年MM月dd日 HH:mm")

#define kDEFAULT_DATE_TIME_FORMAT33 (@"yyyy-MM-dd HH")   //时间格式3
#define kDEFAULT_DATE_TIME_FORMAT4 (@"MM-dd")   //时间格式6
#define kDEFAULT_DATE_TIME_FORMAT5 (@"MM-dd HH:mm")   //时间格式4
#define kDEFAULT_DATE_TIME_FORMAT6 (@"HH:mm")   //时间格式10
#define kDEFAULT_DATE_TIME_FORMAT7 (@"yyyy年MM月")   //时间格式5
#define kDEFAULT_DATE_TIME_FORMAT8 (@"yyyy年MM月dd日")   //时间格式8
#define kDEFAULT_DATE_TIME_FORMAT9 (@"MM月dd日HH时mm分")   //时间格式9
#define kDEFAULT_DATE_TIME_FORMAT10 (@"HH时mm分")   //时间格式10
#define kDEFAULT_DATE_TIME_FORMAT11 (@"MM月dd日")   //时间格式11
#define kDEFAULT_DATE_TIME_FORMAT12 (@"yyyy.MM.dd")   //时间格式11
#define kDEFAULT_DATE_TIME_FORMAT13 (@"MM/dd")   //时间格式11
#define kDEFAULT_DATE_TIME_FORMAT14 (@"M月d日HH:mm")   //时间格式9
#define kDEFAULT_DATE_TIME_FORMAT15 (@"mm:ss")   //时间格式9

#define kDEFAULT_DATE_FORMAT (@"yyyy-MM-dd")
#define kDEFAULT_DATE_FORMAT1 (@"yyyy/MM/dd")
#define kDEFAULT_DATE_FORMAT2 (@"yyyyMMdd")
#define kDEFAULT_DATE_VALUE  @"1900-01-01 00:00:00"  //系统最初时间
#define kOnly_Year_Format (@"yyyy")
#define kOnly_Month_Format (@"MM")
#define kOnly_Day_Format (@"dd")
#define kOnly_Time_Format (@"HH:mm")
#define kLocaleIdentifier @"en_US"

NS_ASSUME_NONNULL_BEGIN

@interface NSDate (Time)

/** 得到当前时间相对1970时间的字符串，精度到秒*/

+ (NSString *)ac_getCurrentTimeStringToMilliSecond;

//// 获取指定时间戳年份
//+ (NSString *)getYearTimes:(long)time;
//// 获取指定时间戳月份
//+ (NSString *)getMonthTimes:(long)time;
//// 获取指定时间戳日期
//+ (NSString *)getDayTimes:(long)time;

+ (NSDate *)timeToDate:(long)timestamp;

/**
 时间戳转时间的方法:
 
 @param timeSp <#timeSp description#>
 @param format <#format description#>
 
 */
+  (NSString *)NSTimeSpToNSDateString:(NSInteger)timeSp;

/**
 时间戳  转成
 ////   1）1分钟以内 显示        :    刚刚
 ////   2）1小时以内 显示        :    X分钟前
 ///    3）今天或者昨天 显示      :    今天 09:30   昨天 09:30
 ///    4) 今年显示              :   09月12日
 ///    5) 大于本年      显示    :    2013/09/09
 
 @param dateString <#dateString description#>
 @return <#return value description#>
 */
+ (NSString *)NSTimeSpToformateDate:(NSString *)dateString;

/**
 时间格式转换的方法
 
 @param timeStr <#timeStr description#>
 @param format <#format description#>
 
 */
+(NSString *)NSDateStringTotimeSp:(NSString *)timeStr
                           format:(NSString*)format;

/// 是否是当天
+ (BOOL)checkTheDateIsTaday:(long long)secs;
///获取当前时间戳
+(NSString *)getNowTimeStamp;


/** 获取到的时间字符串转成NSDate */
+ (NSDate *)timeStringToDate: (NSString *)timeString ;
/** 把NSDate转成自己需要的时间格式 */
- (NSString *)dateToRequiredString;


/*!
 会话列表会话时间转换

 @param secs    Unix时间戳（秒）
 @return        可视化的时间字符串

 @discussion 如果该时间是今天的，则返回值为"HH:mm"格式的字符串；
 如果该时间是昨天的，则返回字符串资源中Yesterday对应语言的字符串；
 如果该时间是昨天之前或者今天之后的，则返回"yyyy-MM-dd"的字符串。
 */
+ (NSString *)convertConversationTime:(long long)secs;

/*!
 聊天页面消息时间转换

 @param secs    Unix时间戳（秒）
 @return        可视化的时间字符串

 @discussion 如果该时间是今天的，则返回值为"HH:mm"格式的字符串；
 如果该时间是昨天的，则返回"Yesterday HH:mm"的字符串（其中，Yesterday为字符串资源中Yesterday对应语言的字符串）；
 如果该时间是昨天之前或者今天之后的，则返回"yyyy-MM-dd HH:mm"的字符串。
 */
+ (NSString *)convertMessageTime:(long long)secs;

@end

NS_ASSUME_NONNULL_END
