//
//  EMOSkillModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/14.
//

#import "EMOSkillModel.h"

@implementation EMOSkillModel

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"skillId":@"id"};
}

+ (NSDictionary *)mj_objectClassInArray {
    return @{
            @"childrens" : EMOSkillModel.class
    };
}

@end
