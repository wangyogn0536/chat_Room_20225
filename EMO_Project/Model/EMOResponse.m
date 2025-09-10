//
//  EMOResponse.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMOResponse.h"

@implementation EMOResponse

- (BOOL)isSucc {
    return (self.code == 200);
}

@end
