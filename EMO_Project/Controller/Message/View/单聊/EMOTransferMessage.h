//
//  EMOTransferMessage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/16.
//

#import <RongIMLibCore/RongIMLibCore.h>

NS_ASSUME_NONNULL_BEGIN

#define RCDTransferMessageTypeIdentifier @"Transfer"

@interface EMOTransferMessage : RCMessageContent<NSCoding>

@property (nonatomic, strong) NSString *content;


+ (instancetype)messageWithContent:(NSString *)content;

@end

NS_ASSUME_NONNULL_END
