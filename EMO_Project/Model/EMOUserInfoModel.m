//
//  EMOUserInfoModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMOUserInfoModel.h"

@implementation EMOUserInfoModel

+ (NSDictionary *)mj_objectClassInArray {
    return @{
        
        @"room" : EMORoomsModel.class,
        @"skill_info" : EMOSkillModel.class,
        @"personality" : EMOListModel.class

        };
}



@end
