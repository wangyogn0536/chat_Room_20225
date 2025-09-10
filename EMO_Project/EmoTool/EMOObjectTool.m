//
//  EMOObjectTool.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOObjectTool.h"

@implementation EMOObjectTool

+ (void)EMOPostNotificationClass:(Class)className event:(NSInteger)event param:(nullable NSDictionary *)param
{
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    [dict setValue:@(1) forKey:@"_notify_event_type"];
    [dict setValue:@(event) forKey:@"_notify_event_event"];
    [dict setObject:param forKey:@"_notify_event_param"];
    
    [[NSNotificationCenter defaultCenter] postNotificationName:EMOClassNameNotifi(className) object:nil userInfo:dict];
}

@end
