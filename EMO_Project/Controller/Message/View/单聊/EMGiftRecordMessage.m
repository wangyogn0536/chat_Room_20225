//
//  EMGiftRecordMessage.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMGiftRecordMessage.h"

@implementation EMGiftRecordMessage
///初始化
///
+ (instancetype)messageWithContent:(NSString *)content {
    EMGiftRecordMessage *text = [[EMGiftRecordMessage alloc] init];
    if (text) {
        text.content = content;
    }
    return text;
}

///消息是否存储，是否计入未读数
+ (RCMessagePersistent)persistentFlag {
    return MessagePersistent_ISCOUNTED;
}

///将消息内容编码成json
- (NSData *)encode {
    NSMutableDictionary *dataDict = [NSMutableDictionary dictionary];
    [dataDict setObject:self.content forKey:@"content"];
    if (self.extra) {
        [dataDict setObject:self.extra forKey:@"extra"];
    }
    NSData *data = [NSJSONSerialization dataWithJSONObject:dataDict options:kNilOptions error:nil];
    return data;
}

///将json解码生成消息内容
- (void)decodeWithData:(NSData *)data {
    if (data) {
        __autoreleasing NSError *error = nil;
        NSDictionary *dictionary = [NSJSONSerialization JSONObjectWithData:data options:kNilOptions error:&error];
        if (dictionary) {
            self.content = dictionary[@"content"];
            self.extra = dictionary[@"extra"];
        }
    }
}

/// 会话列表中显示的摘要
- (NSString *)conversationDigest {
    return [NSString stringWithFormat:@"[表情]"];
}

///消息的类型名
+ (NSString *)getObjectName {
    return RCDGifteRecordMessageTypeIdentifier;
}

@end
