//
//  EMOCheckTool.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import "EMOCheckTool.h"

#import <sys/utsname.h>              /*设备型号*/
#import <AVFoundation/AVFoundation.h>


@implementation EMOCheckTool

+ (instancetype)shareInstance {
    static EMOCheckTool *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[EMOCheckTool alloc] init];
    });
    return instance;
}


+ (BOOL)iPhoneDeviceVersion:(CGFloat)version{
    return [[[UIDevice currentDevice] systemVersion] floatValue]>=version;
}


/*! @brief *
 *  是否允许推送
 */
+ (BOOL)isAllowedNotification{
    if (ZL_IOS8) {
        UIUserNotificationSettings *setting = [[UIApplication sharedApplication] currentUserNotificationSettings];
        if (UIUserNotificationTypeNone != setting.types) {
            return YES;
        }
    }else {//iOS7
        _Pragma("clang diagnostic push")
        _Pragma("clang diagnostic ignored \"-Wdeprecated-declarations\"")
        
        UIRemoteNotificationType type = [[UIApplication sharedApplication] enabledRemoteNotificationTypes];
        if(UIRemoteNotificationTypeNone != type){
            return YES;
        }
        __PRAGMA_POP_NO_EXTRA_ARG_WARNINGS
        
    }
    return NO;
    
}

+ (BOOL)isNullObject:(id)anObject
{
    if (!anObject || [anObject isKindOfClass:[NSNull class]]) {
        return YES;
    }else{
        return NO;
    }
}

/**
 判断数组是否为空
 */
+ (BOOL)arrayIsNull:(NSArray *)array{
    
    if (![array isKindOfClass:[NSArray class]]) {
        return YES;
    }
    if (array == nil || [array isKindOfClass:[NSNull class]] || array.count == 0){
        return YES;
    }else{
        return NO;
    }
}

/**
 判断数组是否为空
 */
+ (BOOL)dictIsNull:(NSDictionary *)dict{
    
    if (![dict isKindOfClass:[NSDictionary class]]) {
        return YES;
    }
    if (dict == nil || [dict isKindOfClass:[NSNull class]] || [dict allKeys].count == 0){
        return YES;
    }else{
        return NO;
    }
}

+ (BOOL)checkValue:(id)value key:(id)key
{
    if(CheckObjectNull(value)||CheckObjectNull(key)){
        return YES;
    }else{
        return NO;
    }
}

/*! @brief *
 *  是否有麦克风使用权限
 *
 *  @param authorized 有权限回调
 *  @param restricted 无权限回调
 */
+(void)soundAuthorizationStatusAuthorized:(void(^)(void))authorized restricted:(void(^)(void))restricted
{
    
    if ([[AVAudioSession sharedInstance] respondsToSelector:@selector(requestRecordPermission:)]) {
        [[AVAudioSession sharedInstance] requestRecordPermission:^(BOOL granted) {
            if (granted) {
                NSLog(@"允许使用麦克风！");
                authorized();
            }else {
                NSLog(@"不允许使用麦克风！");
                if(restricted)
                {
                    restricted();
                }
            }
        }];
    }
}

@end
