//
//  EMOPersonalityModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMOPersonalityModel.h"

@implementation EMOPersonalityModel

/* 数组中存储模型数据，需要说明数组中存储的模型数据类型 */
+(NSDictionary *)mj_objectClassInArray
{
    return @{
             @"list" : @"EMOListModel"
             };
}

@end

@implementation EMOListModel

@end
