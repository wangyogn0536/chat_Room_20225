//
//  EMOAccountModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMOAccountModel.h"

@implementation EMOAccountModel

+ (instancetype)shareUser {
    static dispatch_once_t onceToken;
    static EMOAccountModel *user = nil;
    dispatch_once(&onceToken, ^{
        user = [[EMOAccountModel alloc] init];
    });
    return user;
}

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"isNew":@"new"};
}

+ (void)saveUerInfo:(NSDictionary *)userInfo{
    NSData *Userdata= [NSJSONSerialization dataWithJSONObject:userInfo options:NSJSONWritingPrettyPrinted error:nil];
    [USERDEFAULTS setObject: Userdata forKey:EMO_USERINFO];
    [USERDEFAULTS synchronize];
}

+ (void)cleanUserInfoMessage{
    USER.info = nil;
    NSData *Userdata= [NSJSONSerialization dataWithJSONObject:@{} options:NSJSONWritingPrettyPrinted error:nil];
    [USERDEFAULTS setObject:Userdata forKey:EMO_USERINFO];
    [USERDEFAULTS synchronize];
}

+ (EMOAccountModel *)getUserInfo{
    
    NSData *data = [USERDEFAULTS objectForKey:EMO_USERINFO];
    if (data) {
        NSDictionary *userDic =[NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingMutableLeaves error:nil];
        USER.info = [EMOAccountModel mj_objectWithKeyValues:userDic];
        NSLog(@"USER.info%@",USER.info);
        return USER.info;
    }
    return nil;
}

+ (NSDictionary *)mj_objectClassInArray {
    return @{
             
        @"im_config" : EMOIMSDKModel.class,

        };
}

@end

@implementation EMOIMSDKModel


@end

