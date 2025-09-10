//
//  EMOIMMSGProcess.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import <Foundation/Foundation.h>

#import <RCVoiceRoomLib/RCVoiceRoomLib.h>
#import <RongIMLib/RongIMLib.h>
NS_ASSUME_NONNULL_BEGIN

@class EMORoomChatModel;
@class EMOUserInfo;
@class EMOLotteryModel;

typedef void(^EMOIMMSGProcessBlock)(long messageId);

@interface EMOIMMSGProcess : NSObject

/*
 RCIM  单聊 消息发送
/// @param conversationType    发送消息的会话类型
@param targetId            发送消息的目标会话ID
@param content             消息的内容
@param pushContent         接收方离线时需要显示的远程推送内容
*/
+(RCMessage *)sendMessage:(RCConversationType)conversationType
                 targetId:(NSString *)targetId
                  content:(RCMessageContent *)content
              pushContent:(NSString *)pushContent
                     succ:(EMOIMMSGProcessBlock)succ;

+(RCMessage *)sendMediaMessage:(RCConversationType)conversationType
                 targetId:(NSString *)targetId
                  content:(RCMessageContent *)content
              pushContent:(NSString *)pushContent
                     succ:(EMOIMMSGProcessBlock)succ;

///发送超级群消息
+ (void)sendSuperMessage:(RCMessageContent *)message
               pushContent:(NSString *)pushContent
                  pushData:(NSString *)pushData
                   success:(void (^)(void))successBlock;

///删除会话消息
+ (void)deleteMessages:(RCConversationType)conversationType
              targetId:(NSString *)targetId
               success:(void (^)(void))successBlock;
///设置置顶消息
+ (void)setConversationToTop:(RCConversationType)conversationType targetId:(NSString *)targetId isTop:(BOOL)isTop;
///获取消息置顶状态
+ (BOOL)getConversationTopStatus:(RCConversationType)conversationType targetId:(NSString *)targetId;
// TODO: 发送 群 各类消息

// 发送抽奖消息
+ (EMORoomChatModel *)sendGroupLotteryMessage:(NSString*)msgType groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from lottery:(EMOLotteryModel*)lottery;

// 发送聊天室文本消息
+ (EMORoomChatModel *)sendGroupTextMessage:(NSString*)msgType content:(NSString*)content groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to;

// 发送群消息
+ (EMORoomChatModel *)sendGroupCustomMessage:(NSString*)msgType content:(NSString*)content groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to;

// 发送礼物消息
+ (EMORoomChatModel *)sendGroupGiftMessage:(NSString*)msgType content:(NSString*)content groupID:(NSString *)group_id gift:(EMOGiftModel *)gift fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to;

/// 发送送礼消息
/// - Parameters:
///   - msgType: 消息类型
///   - content: 消息内容
///   - group_id: <#group_id description#>
///   - giftInfo: 礼物信息
///   - fromUserInfo: 送礼用户信息
///   - receivers: 收礼对象数组
+ (EMORoomChatModel *)sendRoomGiftMessageContent:(NSString*)content groupID:(NSString *)group_id giftInfo:(EMOGiftModel *)giftInfo fromUserInfo:(EMOUserInfo*)fromUserInfo receivers:(NSArray*)receivers;


/// 发送全服礼物消息
/// - Parameters:
///   - roomModel: 房间信息
///   - gift: 礼物信息
///   - fromUserInfo: 送礼用户信息
///   - receivers: 收礼用户数组
+ (void)sendRoomFullGiftMessageRoomInfo:(EMORoomModel *)roomModel gift:(EMOGiftModel *)gift fromUserInfo:(EMOUserInfo*)fromUserInfo receivers:(NSArray*)receivers toUserInfo:(EMOUserInfo*)toInfo;
// 发送全服礼物广播消息
+ (void)sendGroupFullGiftMessageRoomInfo:(EMORoomModel *)roomModel gift:(EMOGiftModel *)gift fromUser:(EMOUserInfo*)from toUser:(EMOUserInfo*)to;
///抽奖消息全服广播
+ (EMORoomChatModel *)sendGroupFullLotteryMessageContent:(NSString *)content lotery:(EMOLotteryModel *)lotery fromUser:(EMOUserInfo*)from;

// 发送群文本消息 带有 @ 功能
+ (EMORoomChatModel *)sendGroupTextAtContent:(NSString*)content groupID:(NSString *)group_id fromUser:(EMOUserInfo*)from users:(NSMutableArray *)userList;
@end

NS_ASSUME_NONNULL_END
