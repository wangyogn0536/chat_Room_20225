//
//  EMORoomModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/27.
//

#import "EMORoomModel.h"

@implementation EMORoomModel

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"template_type":@"template"};
}

+ (NSDictionary *)mj_objectClassInArray {
    return @{
            @"backimg_list" : EMORoomBackImgModel.class
    };
}

@end


@implementation EMORoomBackImgModel

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"imageId":@"id"};
}


@end
@implementation EMORCRoomInfoModel


@end

@implementation EMOUserInfo

+ (NSDictionary *)mj_objectClassInArray {
    return @{
        @"skill_info" : EMOSkillModel.class
        };
}

@end


@implementation EMOWheatList

/* 数组中存储模型数据，需要说明数组中存储的模型数据类型 */
+(NSDictionary *)mj_objectClassInArray
{
    return @{
             @"user_info" : @"EMOUserInfo"
             };
}

@end
