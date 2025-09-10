//
//  EMOCustomModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/5.
//

#import "EMOCustomModel.h"

@implementation EMOCustomModel

- (EMOIChatCustomType)customType{
    
    if ([self.type isEqualToString:@"transfer"]) {
        return transfer;
    }
    
    return customDefult;
};

@end
