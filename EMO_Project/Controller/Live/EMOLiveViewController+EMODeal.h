//
//  EMOLiveViewController+EMODeal.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOLiveViewController.h"

NS_ASSUME_NONNULL_BEGIN


@interface EMOLiveViewController (EMODeal)<RCVoiceRoomDelegate>


// 用户进入房间 声网逻辑处理
- (void)joinLiveAction;

- (void)giftAnimation:(EMOUserInfo *)info view:(UIView *)startView gift:(EMOGiftModel *)gift;

- (void)startAnimationAction:(NSMutableArray *)users gift:(EMOGiftModel *)gift view:(UIView *)startView charm:(NSDictionary *)charmDict;

///获取麦位信息
-(RCVoiceSeatInfo *)getUserSeatWithUserId:(NSInteger)userId;
///获取除房主位外的第一个空座位
-(RCVoiceSeatInfo *)getNoPeopleSeat;

/// 根据麦位序号获取当前麦位信息
-(RCVoiceSeatInfo *)getSeatInfoWithWheat:(NSInteger)wheat;

///获取用户麦位
-(NSInteger)getUserWheat:(NSInteger)userId;

-(NSMutableArray *)getSeatUserIdList;



#pragma mark 融云通知事件处理
///房间信息初始化完毕
- (void)ryroomKVDidReady;
/// 任何房间信息的修改都会触发此回调。
/// /// 第一次加入房间时也会触发回调
- (void)ryroomInfoDidUpdate:(RCVoiceRoomInfo *)roomInfo;

/// 房间关闭
- (void)ryroomDidClosed;

/// 任何麦位的变化都会触发此回调。
- (void)ryseatInfoDidUpdate:(NSArray<RCVoiceSeatInfo *> *)seatInfolist;

/// 某个主播上麦回调，包含自己上麦也会触发此回调
/// @param seatIndex 麦位号
/// @param userId 用户Id
- (void)ryuserDidEnterSeat:(NSInteger)seatIndex user:(NSString *)userId;

/// 某个主播下麦回调，包含自己下麦也会触发此回调
/// @param seatIndex 麦位号
/// @param userId 用户Id
- (void)ryuserDidLeaveSeat:(NSInteger)seatIndex user:(NSString *)userId;

/// 观众进房回调
/// @param userId 观众Id
- (void)ryuserDidEnter:(NSString *)userId;

/// 观众退房回调
/// @param userId 观众Id
- (void)ryuserDidExit:(NSString *)userId;

/// 用户麦克风状态变化回调
/// @param index 麦位序号
/// @param speaking 是否正在说话
/// @param audioLevel 音量值
- (void)ryseatSpeakingStateChanged:(BOOL)speaking atIndex:(NSInteger)index audioLevel:(NSInteger)level;

/// 收到房间通知
/// @param name 通知的名称
/// @param content 通知的内容
- (void)ryroomNotificationDidReceive:(NSString *)name content:(NSString *)content;

/// 收到自己被抱上麦的请求
- (void)rypickSeatDidReceiveBy:(NSString *)userId;

/// 收到自己被抱下麦的通知
- (void)rykickSeatDidReceive:(NSUInteger)seatIndex;

/// 发送的排麦请求得到房主或管理员同意
- (void)ryrequestSeatDidAccept;

/// 发送的排麦请求被房主或管理员拒绝
- (void)ryrequestSeatDidReject;

/// 排麦列表发生变化
- (void)ryrequestSeatListDidChange;

/// 用户被踢出房间的回调
/// @param targetId 被踢出房间的用户id
/// @param userId 执行踢某人出房间的用户id
- (void)ryuserDidKickFromRoom:(NSString *)targetId byUserId:(NSString *)userId;


@end

NS_ASSUME_NONNULL_END
