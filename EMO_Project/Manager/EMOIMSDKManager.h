//
//  EMOIMSDKManager.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@class EMOOrderModel;
@interface EMOIMSDKManager : NSObject

/** 是否可回复 */
@property (nonatomic, assign) NSInteger    inReceive;
///是否遇见通话
@property (nonatomic, assign) BOOL    inYJChatTalk;


+ (instancetype)shared;

// 初始化IM SDK
-(void)initRYIMSDK;

- (void)loginIMSDK:(dispatch_block_t)succ fail:(dispatch_block_t)fail;
// 退出IM SDK
- (void)loginOut;

- (void)receiveAction;
// 退出回复状态
- (void)receiveEnd;

///倒计时
- (void)countDownWithAllSecond:(NSInteger)allSecond perSecond:(void(^)(NSInteger second))perSecond end:(void(^)(void))end;
///取消定时器
-(void)cancleTime;

@end

NS_ASSUME_NONNULL_END
