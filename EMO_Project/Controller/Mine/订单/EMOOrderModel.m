//
//  EMOOrderModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/8.
//

#import "EMOOrderModel.h"

@implementation EMOOrderModel

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"orderId":@"id"};
}

@end
