//
//  EMOTalkMessage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/29.
//

#import <RongIMLibCore/RongIMLibCore.h>

NS_ASSUME_NONNULL_BEGIN

#define EMOTalkMessageTypeIdentifier @"RC:VCSummary"

@interface EMOTalkMessage : RCCallSummaryMessage<NSCoding>

@property (nonatomic, strong) NSString *content;


+ (instancetype)messageWithContent:(NSString *)content;


@end

NS_ASSUME_NONNULL_END
