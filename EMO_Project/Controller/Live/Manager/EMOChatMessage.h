//
//  EMOChatMessage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/18.
//

#import <RongIMLibCore/RongIMLibCore.h>

NS_ASSUME_NONNULL_BEGIN

#define RCGroupMessageTypeIdentifier @"EMOChatMessage"


@interface EMOChatMessage : RCMessageContent

@property (nonatomic, strong) NSString *content;


+ (instancetype)messageWithContent:(NSString *)content;


@end

NS_ASSUME_NONNULL_END
