//
//  EMONobleModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMONobleModel.h"

@implementation EMONobleModel


+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"nobleId":@"id"};
}


/* 数组中存储模型数据，需要说明数组中存储的模型数据类型 */
+(NSDictionary *)mj_objectClassInArray
{
    return @{
             @"privilege_list" : @"EMOPrivilegeModel"
             };
}

@end

@implementation EMOPrivilegeModel


+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"msgContent":@"description"};
}

@end

