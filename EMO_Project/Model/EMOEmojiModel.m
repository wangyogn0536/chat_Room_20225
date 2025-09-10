//
//  EMOEmojiModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMOEmojiModel.h"

@implementation EMOEmojiModel

/* 数组中存储模型数据，需要说明数组中存储的模型数据类型 */
+(NSDictionary *)mj_objectClassInArray
{
    return @{
             @"emoji" : EMOEmojiList.class
             };
}

@end


@implementation EMOEmojiList

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"emoji_id":@"id"};
}

@end
