//
//  EMOBlackMessage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import <RongIMLibCore/RongIMLibCore.h>

NS_ASSUME_NONNULL_BEGIN
#define EMOBlackMessageTypeIdentifier @"Black"

@interface EMOBlackMessage : RCMessageContent<NSCoding>

@property (nonatomic, strong) NSString *content;


+ (instancetype)messageWithContent:(NSString *)content;


@end

NS_ASSUME_NONNULL_END
