//
//  EMOChatGiftMessage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/14.
//

#import <RongIMLibCore/RongIMLibCore.h>

NS_ASSUME_NONNULL_BEGIN

#define RCChatGiftMessageTypeIdentifier @"Gift"

@interface EMOChatGiftMessage : RCMessageContent<NSCoding>

@property (nonatomic, strong) NSString *content;


+ (instancetype)messageWithContent:(NSString *)content;

@end

NS_ASSUME_NONNULL_END
