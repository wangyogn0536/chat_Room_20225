//
//  EMOUserBindModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOUserBindModel.h"

@implementation EMOUserBindModel

+ (NSDictionary *)mj_objectClassInArray {
    return @{
             
        @"real_auth" : EMORealAuthModel.class,

        };
}

@end

@implementation EMORealAuthModel


@end


@implementation EMOAccountBindModel

+ (NSDictionary *)mj_objectClassInArray {
    return @{
             
        @"tx_alipay_info" : EMOBindModel.class,
        @"tx_weixin_info" : EMOBindModel.class,
        @"tx_default_info" : EMOBindModel.class,

        };
}


@end

@implementation EMOBindModel



@end
