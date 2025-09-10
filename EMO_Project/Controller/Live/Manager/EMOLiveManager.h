//
//  EMOLiveManager.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import <Foundation/Foundation.h>
#import "EMOGiftAnimation.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOLiveManagerErrorBlock)(RCVoiceRoomErrorCode code, NSString *msg);

typedef void(^EMORoomMessageErrorBlock)(RCErrorCode nErrorCode, long messageId);


typedef void(^EMOLiveManagerBlock)(NSInteger code);
typedef void(^EMOLiveManagerSuccessrBlock)(NSArray * listArray);

@interface EMOLiveManager : NSObject

+ (instancetype)shared;

/** 频道ID  */
@property (nonatomic, assign) NSInteger    channel_id;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * roomAvatar;

/** 是否在房间内   0 不在  1 在 */
@property (nonatomic, assign) NSInteger    inRoom;

@property (nonatomic, copy) NSString   * roomIdStr;

@property (nonatomic, assign) BOOL  isHost;


// 设置房间封面
- (void)setRoomAvatar:(NSString *)roomAvatar;

// 退出登录
- (void)loginOutLiveManager;

/// 进入房间
/// @param roomId 房间ID
- (void)joinRoomAction:(NSString *)roomId roomName:(NSString *)roomNameStr pwd:(NSString *)pwdStr creat:(BOOL)isCreat;


/// 收起房间
- (void)narrowRoomAction;

// 关闭房间
- (void)closeRoomActionsuc:(dispatch_block_t)suc;

- (void)closeRoomAction:(NSString *)roomId suc:(dispatch_block_t)suc;

/*融云*/
///获取麦位
-(NSArray *)getCurrentNewSeatInfo;


///用户主动上麦
-(void)userEnterSeat:(NSInteger)seatIndex suc:(dispatch_block_t)suc fail:(dispatch_block_t)fail;
///用户主动下麦
-(void)userLeaveSeatSuc:(dispatch_block_t)suc fail:(dispatch_block_t)fail;
///用户更换麦位
-(void)userChangeSeat:(NSInteger)changeSeatIndex suc:(dispatch_block_t)suc fail:(dispatch_block_t)fail;
/// 申请排麦
-(void)userRequestSeatSuccess:(dispatch_block_t)suc;
///取消排麦
-(void)userCancelRequestSeatSuccess:(dispatch_block_t)suc;

/* 管理员*/
//更新麦位扩展属性
-(void)managerUpdteSeatInfo:(NSInteger)seatIndex extra:(NSString *)seatExtra suc:(dispatch_block_t)suc;

///同意用户上麦
-(void)managerAcceptRequestSeat:(NSString *)userId Success:(dispatch_block_t)suc;
///拒绝用户上麦
-(void)managerRejectRequestSeat:(NSString *)userId Success:(dispatch_block_t)suc;
/// 获取当前排麦的用户列表
- (void)managerGetRequestSeatUserIds:(EMOLiveManagerSuccessrBlock)suc;

///抱上麦
-(void)managerPicUserToSeat:(NSString *)userIdStr suc:(dispatch_block_t)suc;
///抱下麦
-(void)managerPicUserLeaveSeat:(NSString *)userIdStr suc:(dispatch_block_t)suc;
///踢出房间
-(void)managerKickUserToRoom:(NSString *)userIdStr suc:(dispatch_block_t)suc;
///锁定/解锁 单个麦位，强制该位用户下麦
-(void)managerLockSeat:(NSInteger)seatIndex lock:(BOOL)isLocked suc:(dispatch_block_t)suc;
/// 将所有麦位锁麦或者解除锁麦,不会锁定有人的麦位
-(void)managerLockOtherSeat:(BOOL)isLocked;
///静音某个麦位
-(void)managerMuteSeat:(NSInteger)seatIndex mute:(BOOL)isMute;
///静音除了自己的所有麦位
-(void)mangerMuteOtherSeat:(BOOL)isMute;
///静音所有远程音频
-(void)managerMuteAllRemoteStreams:(BOOL)isMute;
///更新房间信息
-(void)managerChangeRoomInfo:(RCVoiceRoomInfo *)roomInfo suc:(dispatch_block_t)suc;
/// 开启本地声音采集
- (void)enableLocalAudio:(BOOL)enabled;
///设置是否使用扬声器
- (void)speakPhoneOn:(BOOL)on;

/// 发送信息
-(void)sendMessage:(RCMessageContent *)message sucess:(dispatch_block_t)sucess fail:(EMOLiveManagerErrorBlock)fail;

/// 发送聊天室消息
- (void)sendRoomMessage:(RCMessageContent *)message targetId:(NSString *)targetId sucess:(dispatch_block_t)sucess fail:(EMORoomMessageErrorBlock)fail;

/// 启用/关闭扬声器播放  true：切换到外放  false：切换到听筒
- (void)speakPhoneOn:(BOOL)on;

-(void)checkUserCreatRoomAuthSucces:(EMOLiveManagerBlock)succes;


// 进入当前房间
- (void)bubblesAction;


// 房间日志
- (void)reportRoomActionEvent:(NSString *)event UserId:(NSString *)userId Wheat:(NSString *)wheat;

@end

NS_ASSUME_NONNULL_END
