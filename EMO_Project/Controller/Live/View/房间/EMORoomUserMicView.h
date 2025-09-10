//
//  EMORoomUserMicView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import <UIKit/UIKit.h>

@class RCVoiceSeatInfo;

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomUserMicView : UIView

/** <#statements#>  */
@property (nonatomic, strong) RCVoiceSeatInfo   * seatInfo;
@property (nonatomic, strong) EMOWheatList   * micModel;
@property (nonatomic, strong) EMOUserInfo   * userModel;
///是否是房主
@property (nonatomic, assign) BOOL    isHost;
/** 是否是管理  */
@property (nonatomic, assign) BOOL    isManager;
////是否是默认十人模版
@property (nonatomic, assign) BOOL    isDefault;

/** 是否是老板  */
@property (nonatomic, assign) BOOL    isBoos;

/** 头像  */
@property (nonatomic, strong, readonly) UIImageView   * avatarView;

/** 离开状态  */
@property (nonatomic, strong, readonly) UIImageView   * leaveView;

/// 初始化方法
/// @param type 座位类型
/// @param isHost 是否为主持
//- (instancetype)initMic:(EMORoomMicType)type host:(BOOL)isHost wheat:(NSInteger)wheat;
- (instancetype)initWithAvatarWidth:(CGFloat)avatarW Spacing:(CGFloat)space wheat:(NSInteger)wheat;
//
///** 麦克风是否开启  */
//@property (nonatomic, assign) BOOL    is_wheat_fashen;

//绑定房主信息
- (void)bindRoomHostUserDetail:(EMOUserInfo *)userInfo;

///更新麦位信息
- (void)bindMicData:(RCVoiceSeatInfo *)micModel UserDetail:(EMOUserInfo *)userInfo isBoos:(BOOL)isBoos;

// 锁麦/解锁
- (void)lockWheatAction:(BOOL)isLock;

// 操作魅力值
- (void)charmOneChange:(BOOL)isOpen;

// 更新魅力值
- (void)changeWheatCharm:(NSString *)value;

// 清除魅力值
- (void)cleanCharmAction;

// 开始倒计时
- (void)downSecondAction:(NSInteger)second;

// 取消定时器
- (void)cancelSecondAction;

//  麦克风操作
- (void)mikeOpenOrCloseAction:(BOOL)isOpen;

// GIF 图展示
- (void)mikeGifShowAction:(NSDictionary *)resultDic;

// 说话播放声波
- (void)playSpeakShowSVGAAction;

// 更新信息
- (void)updateMicMessage;

@end

NS_ASSUME_NONNULL_END
