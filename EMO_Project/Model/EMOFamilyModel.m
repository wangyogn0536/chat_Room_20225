//
//  EMOFamilyModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/22.
//

#import "EMOFamilyModel.h"

@implementation EMOFamilyModel

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"familyId":@"id"};
}

@end

@implementation EMOFamilyUserModel

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"familyUserId":@"id"};
}

@end
