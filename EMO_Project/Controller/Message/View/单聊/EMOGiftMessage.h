//
//  EMOGiftMessage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import <RongIMLibCore/RongIMLibCore.h>

NS_ASSUME_NONNULL_BEGIN

#define RCDGifteMessageTypeIdentifier @"Gif"

@interface EMOGiftMessage : RCMessageContent<NSCoding>

@property (nonatomic, strong) NSString *content;


+ (instancetype)messageWithContent:(NSString *)content;

@end

NS_ASSUME_NONNULL_END
