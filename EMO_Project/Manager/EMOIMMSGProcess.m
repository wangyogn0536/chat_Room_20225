//
//  EMOIMMSGProcess.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import "EMOIMMSGProcess.h"
#import "EMOSingleChatVC.h"

@implementation EMOIMMSGProcess

//RCIM  消息发送
+(RCMessage *)sendMessage:(RCConversationType)conversationType
                     targetId:(NSString *)targetId
                      content:(RCMessageContent *)content
                  pushContent:(NSString *)pushContent
                         succ:(EMOIMMSGProcessBlock)succ
{
    RCMessage *rcMessage = [[RCCoreClient sharedCoreClient] sendMessage:conversationType targetId:targetId content:content pushContent:pushContent pushData:@"" success:^(long messageId) {
        succ(messageId);
    } error:^(RCErrorCode nErrorCode, long messageId) {
        NSLog(@"send message fail: code=%d err=%d", nErrorCode, messageId);
        RCMessage* message =[[RCCoreClient sharedCoreClient] getMessage:messageId];
        [EMOHUDManager.shareInstance hide];

        if (nErrorCode==REJECTED_BY_BLACKLIST)
        {
            EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventMesasgeBlack, @{@"msg":message});
        }else
        {
            EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventMesasgeFail, @{@"msg":message});
        }
    }];
    return rcMessage;
}

+(RCMessage *)sendMediaMessage:(RCConversationType)conversationType
                 targetId:(NSString *)targetId
                  content:(RCMessageContent *)content
              pushContent:(NSString *)pushContent
                     succ:(EMOIMMSGProcessBlock)succ
{
    RCMessage *rcMessage =[[RCCoreClient sharedCoreClient] sendMediaMessage:ConversationType_PRIVATE targetId:targetId content:content pushContent:pushContent pushData:@"" progress:^(int progress, long messageId) {
        
    } success:^(long messageId) {
        succ(messageId);

    } error:^(RCErrorCode errorCode, long messageId) {
        NSLog(@"send message fail: code=%d err=%d", errorCode, messageId);
        RCMessage* message =[[RCCoreClient sharedCoreClient] getMessage:messageId];

        if (errorCode==REJECTED_BY_BLACKLIST)
        {
            EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventMesasgeBlack, @{@"msg":message});
        }else
        {
            EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventMesasgeFail, @{@"msg":message});
        }

    } cancel:^(long messageId) {
        
    }];
    return rcMessage;

}


+ (void)sendSuperMessage:(RCMessageContent *)message
               pushContent:(NSString *)pushContent
                  pushData:(NSString *)pushData
                   success:(void (^)(void))successBlock
{
    EMOIMSDKModel * model = USER.info.im_info;

    NSString * systemNoti =@"SystemNotiChatRoom";

    NSString *systemNotiPix = FORMAT(@"%@%@",model.prefix,systemNoti);

    RCMessage *msg = [[RCMessage alloc] initWithType:ConversationType_CHATROOM targetId:systemNotiPix channelId:@"" direction:MessageDirection_SEND content:message];

    [[RCCoreClient sharedCoreClient] sendMessage:msg pushContent:pushContent pushData:pushData successBlock:^(RCMessage *successMessage) {
        successBlock();
    } errorBlock:^(RCErrorCode nErrorCode, RCMessage *errorMessage) {
        
    }];
}

/*!
 删除某个会话中的所有消息

 @param conversationType    会话类型，不支持聊天室
 @param targetId            会话 ID
 @param successBlock        成功的回调
 @param errorBlock          失败的回调

 @discussion 此方法删除数据库中该会话的消息记录，同时会整理压缩数据库，减少占用空间

 @remarks 消息操作
 */
+ (void)deleteMessages:(RCConversationType)conversationType
              targetId:(NSString *)targetId
               success:(void (^)(void))successBlock
{
    [[RCCoreClient sharedCoreClient] deleteMessages:conversationType targetId:targetId success:^{
//        [[RCCoreClient sharedCoreClient] removeConversation:conversationType targetId:targetId];
        [[RCCoreClient sharedCoreClient] clearConversations:@[@(targetId.integerValue)]];
        successBlock();
    } error:^(RCErrorCode status) {

    }];
}
/*!
 设置会话的置顶状态

 @param conversationType    会话类型
 @param targetId            会话 ID
 @param isTop               是否置顶
 @return                    设置是否成功

 @discussion 会话不存在时设置置顶，会在会话列表生成会话。
 
 @remarks 会话
 */
+ (void)setConversationToTop:(RCConversationType)conversationType targetId:(NSString *)targetId isTop:(BOOL)isTop
{
    [[RCCoreClient sharedCoreClient] setConversationToTop:conversationType targetId:targetId isTop:isTop];
}
/*!
 获取会话的置顶状态

 @param conversationIdentifier 会话信息

 @discussion 此方法会从本地数据库中，读取该会话是否置顶。

 @remarks 会话
 */
+ (BOOL)getConversationTopStatus:(RCConversationType)conversationType targetId:(NSString *)targetId
{
    RCConversationIdentifier *iden = [[RCConversationIdentifier alloc] initWithConversationIdentifier:conversationType targetId:targetId];
    BOOL isTop=[[RCCoreClient sharedCoreClient] getConversationTopStatus:iden];
    return isTop;
}

/*!
 设置会话的消息提醒状态

 @param conversationType            会话类型
 @param targetId                    会话 ID
 @param channelId                   所属会话的业务标识
 @param level                       消息通知级别
 @param successBlock                设置成功的回调
 @param errorBlock                  设置失败的回调 [status:设置失败的错误码]

 @discussion
 如果您需要移除消息通知，level参数传入RCPushNotificationLevelDefault即可
  
 @remarks 会话
 */
- (void)setConversationChannelNotificationLevel:(RCConversationType)conversationType
                                       targetId:(NSString *)targetId
                                      channelId:(NSString *)channelId
                                          level:(RCPushNotificationLevel)level
                                        success:(void (^)(void))successBlock
                                          error:(void (^)(RCErrorCode status))errorBlock
{
    [[RCChannelClient sharedChannelManager] setConversationChannelNotificationLevel:conversationType targetId:targetId channelId:channelId level:level success:^{
        
    } error:^(RCErrorCode status) {
        
    }];

}



///房间抽奖
+ (EMORoomChatModel *)sendGroupLotteryMessage:(NSString*)msgType groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from lottery:(EMOLotteryModel*)lottery{
    
    EMORoomChatModel * chat = EMORoomChatModel.new;
    chat.fromUserInfo = from;
    chat.roomLotteryInfo = lottery;
    chat.opt = msgType;
    
    NSLog(@"sendGroupLotteryMessage-------------------%@",[chat mj_JSONString]);
    
    EMOChatMessage * message =[EMOChatMessage messageWithContent:@""];
    message.extra=[chat mj_JSONString];

    EMOIMSDKModel * model = USER.info.im_info;

        NSString * systemNoti =@"SystemNotiChatRoom";

        NSString *systemNotiPix = FORMAT(@"%@%@",model.prefix,systemNoti);

        RCMessage *msg = [[RCMessage alloc] initWithType:ConversationType_CHATROOM targetId:systemNotiPix channelId:@"" direction:MessageDirection_SEND content:message];

        [[RCCoreClient sharedCoreClient] sendMessage:msg pushContent:@"" pushData:@"" successBlock:^(RCMessage *successMessage) {
            NSLog(@"******************* 全服抽奖公屏消息 发送成功 *******************");

        } errorBlock:^(RCErrorCode nErrorCode, RCMessage *errorMessage) {
            NSLog(@"send message fail: code=%ld err=%@", nErrorCode, errorMessage);

        }];

//    [[EMOLiveManager shared] sendMessage:message sucess:^{
//
//        NSLog(@"******************* 群消息 发送成功 *******************");
//
//    } fail:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
//        NSLog(@"send message fail: code=%d err=%@", code, msg);
//    }];

    return chat;
}
// 发送聊天室文本消息
+ (EMORoomChatModel *)sendGroupTextMessage:(NSString*)msgType content:(NSString*)content groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to
{
    EMORoomChatModel * chat = EMORoomChatModel.new;
    chat.toUserInfo = to;
    chat.fromUserInfo = from;
    chat.content = content;
    chat.opt = msgType;
    
    NSLog(@"-sendGroupCustomMessage----------%@--------%@",msgType,[chat mj_JSONString]);
    
    RCTextMessage * message = [RCTextMessage messageWithContent:content];
    message.extra=[chat mj_JSONString];
    [[EMOLiveManager shared] sendMessage:message sucess:^{
        
        NSLog(@"******************* 群消息 发送成功 *******************%@",msgType);

    } fail:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        NSLog(@"send message fail: code=%d err=%@", code, msg);
    }];
    
    
    return chat;
}
+ (EMORoomChatModel *)sendGroupCustomMessage:(NSString*)msgType content:(NSString*)content groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to{
    
    EMORoomChatModel * chat = EMORoomChatModel.new;
    chat.toUserInfo = to;
    chat.fromUserInfo = from;
    chat.content = content;
    chat.opt = msgType;
    
    NSLog(@"-sendGroupCustomMessage----------%@--------%@",msgType,[chat mj_JSONString]);
    
    EMOChatMessage * message = [EMOChatMessage messageWithContent:content];
    message.extra=[chat mj_JSONString];
    [[EMOLiveManager shared] sendMessage:message sucess:^{
        
        NSLog(@"******************* 群消息 发送成功 *******************%@",msgType);

    } fail:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        NSLog(@"send message fail: code=%d err=%@", code, msg);
    }];
    
    
    return chat;
}

+ (EMORoomChatModel *)sendGroupGiftMessage:(NSString*)msgType content:(NSString*)content groupID:(NSString *)group_id gift:(EMOGiftModel *)gift fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to{
    
    EMORoomChatModel * chat = EMORoomChatModel.new;
    chat.toUserInfo = to;
    chat.fromUserInfo = from;
    chat.content = content;
    chat.giftInfo = gift;
    chat.opt = msgType;
            
    NSLog(@"--sendGroupGiftMessage-----------------%@",[chat mj_JSONString]);
    
    
    EMOChatMessage * message =[EMOChatMessage messageWithContent:content];
    message.extra=[chat mj_JSONString];
    [[EMOLiveManager shared] sendMessage:message sucess:^{

        NSLog(@"******************* 房间内礼物消息 发送成功 *******************");

    } fail:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {

        NSLog(@"send message fail: code=%d err=%@", code, msg);
    }];
    return chat;
}


+ (EMORoomChatModel *)sendRoomGiftMessageContent:(NSString*)content groupID:(NSString *)group_id giftInfo:(EMOGiftModel *)giftInfo fromUserInfo:(EMOUserInfo*)fromUserInfo receivers:(NSArray*)receivers {
 
    EMORoomChatModel * chatModel = [EMORoomChatModel new];
    chatModel.fromUserInfo = fromUserInfo;
    chatModel.receivers = receivers;
    chatModel.content = content;
    chatModel.giftInfo = giftInfo;
    chatModel.opt = @"ROOM_GIFT";
    
    EMOChatMessage *message = [EMOChatMessage messageWithContent:content];
    message.extra = [chatModel mj_JSONString];
    
    [[EMOLiveManager shared] sendMessage:message sucess:^{
        
        NSLog(@"******************* 房间内礼物消息 发送成功 *******************");

    } fail:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        
        NSLog(@"send message fail: code=%ld err=%@", code, msg);
    }];
    return chatModel;
}

+ (void)sendRoomFullGiftMessageRoomInfo:(EMORoomModel *)roomModel gift:(EMOGiftModel *)gift fromUserInfo:(EMOUserInfo*)fromUserInfo receivers:(NSArray*)receivers toUserInfo:(EMOUserInfo*)toInfo {
    
    EMORoomChatModel * chat = [EMORoomChatModel new];
    chat.receivers = receivers;
    chat.fromUserInfo = fromUserInfo;
    chat.toUserInfo = toInfo;
    chat.content = @"";
    chat.giftInfo = gift;
    chat.roomInfo = roomModel;
    chat.opt = @"FULL_SERVICE_SMALL_GIFT";
            
    NSLog(@"--sendGroupFullGiftMessage-----------------%@",[chat mj_JSONString]);
        
    EMOChatMessage * message =[EMOChatMessage messageWithContent:@"FullGift"];
    
    message.extra=[chat mj_JSONString];
    
    EMOIMSDKModel * model = USER.info.im_info;

    NSString * systemNoti =@"SystemNotiChatRoom";

    NSString *systemNotiPix = FORMAT(@"%@%@",model.prefix,systemNoti);

    RCMessage *msg = [[RCMessage alloc] initWithType:ConversationType_CHATROOM targetId:systemNotiPix channelId:@"" direction:MessageDirection_SEND content:message];

    [[RCCoreClient sharedCoreClient] sendMessage:msg pushContent:@"" pushData:@"" successBlock:^(RCMessage *successMessage) {
        NSLog(@"******************* 全服礼物消息 发送成功 *******************");

    } errorBlock:^(RCErrorCode nErrorCode, RCMessage *errorMessage) {
        NSLog(@"send message fail: code=%ld err=%@", nErrorCode, errorMessage);

    }];
}

+ (void)sendGroupFullGiftMessageRoomInfo:(EMORoomModel *)roomModel gift:(EMOGiftModel *)gift fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to
{
    
    EMORoomChatModel * chat = EMORoomChatModel.new;
    chat.toUserInfo = to;
    chat.fromUserInfo = from;
    chat.content = @"";
    chat.giftInfo = gift;
    chat.roomInfo = roomModel;
    chat.opt = @"FULL_SERVICE_SMALL_GIFT";
            
    NSLog(@"--sendGroupFullGiftMessage-----------------%@",[chat mj_JSONString]);
        
    EMOChatMessage * message =[EMOChatMessage messageWithContent:@"FullGift"];
    message.extra=[chat mj_JSONString];
    
    EMOIMSDKModel * model = USER.info.im_info;

    NSString * systemNoti =@"SystemNotiChatRoom";

    NSString *systemNotiPix = FORMAT(@"%@%@",model.prefix,systemNoti);

    RCMessage *msg = [[RCMessage alloc] initWithType:ConversationType_CHATROOM targetId:systemNotiPix channelId:@"" direction:MessageDirection_SEND content:message];

    [[RCCoreClient sharedCoreClient] sendMessage:msg pushContent:@"" pushData:@"" successBlock:^(RCMessage *successMessage) {
        NSLog(@"******************* 群礼物全服消息 发送成功 *******************");

    } errorBlock:^(RCErrorCode nErrorCode, RCMessage *errorMessage) {
        NSLog(@"send message fail: code=%ld err=%@", nErrorCode, errorMessage);

    }];
}
///抽奖消息全服广播
+ (EMORoomChatModel *)sendGroupFullLotteryMessageContent:(NSString *)content lotery:(EMOLotteryModel *)lotery fromUser:(EMOUserInfo*)from
{
    EMORoomChatModel * chat = EMORoomChatModel.new;
    chat.fromUserInfo = from;
    chat.content = content;
    chat.roomLotteryInfo = lotery;
    chat.opt = @"FULL_SERVICE_LOTTERY_NOTICE";
            
    NSLog(@"--sendGroupFullLotteryMessageRoomInfo-----------------%@",[chat mj_JSONString]);
        
    EMOChatMessage * message =[EMOChatMessage messageWithContent:@"FullGift"];
    message.extra=[chat mj_JSONString];
    
    EMOIMSDKModel * model = USER.info.im_info;

    NSString * systemNoti =@"SystemNotiChatRoom";

    NSString *systemNotiPix = FORMAT(@"%@%@",model.prefix,systemNoti);

    RCMessage *msg = [[RCMessage alloc] initWithType:ConversationType_CHATROOM targetId:systemNotiPix channelId:@"" direction:MessageDirection_SEND content:message];

    [[RCCoreClient sharedCoreClient] sendMessage:msg pushContent:@"" pushData:@"" successBlock:^(RCMessage *successMessage) {
        NSLog(@"******************* 群抽奖全服消息 发送成功 *******************");

    } errorBlock:^(RCErrorCode nErrorCode, RCMessage *errorMessage) {
        NSLog(@"send message fail: code=%d err=%@", nErrorCode, errorMessage);

    }];
    
    return chat;

}


+ (EMORoomChatModel *)sendGroupTextAtContent:(NSString*)content groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from users:(NSMutableArray *)userList{
    
    NSMutableArray *names = @[].mutableCopy;

    if (userList.count != 0) {
        for (NSTextCheckingResult* result in userList) {
            NSRange range = result.range;
            NSString *nameStr = [content substringWithRange:range];
            nameStr = [nameStr substringFromIndex:1];

            NSString *consigCellTextString = [nameStr stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
            
            [names addObject:consigCellTextString];
        }
    }
    
    NSDictionary *dict = @{@"message":content,@"list":names};
    
    EMORoomChatModel * chat = EMORoomChatModel.new;
    chat.fromUserInfo = from;
    chat.content = [dict mj_JSONString];
    chat.opt = @"AT_TEXT_MSG";
    
    NSLog(@"--sendGroupTextAtContent-----------------%@",[chat mj_JSONString]);
    
    EMOChatMessage * message =[EMOChatMessage messageWithContent:content];
    message.extra=[chat mj_JSONString];
    [[EMOLiveManager shared] sendMessage:message sucess:^{
        
        NSLog(@"******************* 群消息 发送成功 *******************");

    } fail:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        NSLog(@"send message fail: code=%d err=%@", code, msg);
    }];

    return chat;

}


@end
