//
//  EMOChannelModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/24.
//

#import "EMOChannelModel.h"

@implementation EMOChannelModel

+ (NSDictionary *)mj_objectClassInArray {
    return @{
             
        @"room_list" : EMOHomeRoomModel.class

        };
}

@end
