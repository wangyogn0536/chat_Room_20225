//
//  EMOHomeRoomModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/20.
//

#import "EMOHomeRoomModel.h"

@implementation EMOHomeRoomModel

+ (NSDictionary *)mj_objectClassInArray {
    return @{
             
        @"online_list" : EMOUserInfoModel.class

    };
}
+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"roomid":@"id"};
}

@end
