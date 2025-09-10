//
//  EMOCommentModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/26.
//

#import "EMOCommentModel.h"

@implementation EMOCommentModel

/* 数组中存储模型数据，需要说明数组中存储的模型数据类型 */
+(NSDictionary *)mj_objectClassInArray
{
    return @{
             @"children" : @"EMOCommentModel"
             };
}

@end
