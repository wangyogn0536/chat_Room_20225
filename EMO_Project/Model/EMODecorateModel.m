//
//  EMODecorateModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMODecorateModel.h"

@implementation EMODecorateModel

+(NSDictionary *)mj_objectClassInArray
{
    return @{
             @"price" : EMODecoratePriceModel.class
             };
}
+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"msgContent":@"description"};
}

@end
@implementation EMODecoratePriceModel

@end
