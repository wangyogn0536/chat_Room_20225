//
//  EMORoomBottomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@class RCVoiceSeatInfo;

@interface EMORoomBottomView : EMOBaseView


/** <#statements#>  */
@property (nonatomic, strong) UIButton   * giftBtn;

/** 麦克风  */
@property (nonatomic, strong, readonly) UIButton   * microBtn;
@property (nonatomic, strong, readonly) UIButton   * chatBtn;

@property (nonatomic, strong) RCVoiceSeatInfo   * seatInfo;
@property (nonatomic, strong) EMOWheatList   * micModel;

/// 用户上下麦
/// @param isUp 是否上麦
- (void)userOnWheatOrDownMic:(BOOL)isUp;

// 绑定底部信息
- (void)bindBootom:(EMOUserInfo *)hostInfo user:(nonnull EMOUserInfo *)userInfo;

///上下麦操作
- (void)userUpDownWheat:(RCVoiceSeatInfo *)wheatModel SeatStatus:(BOOL)isUp;

// index 1喇叭 2麦克风
- (void)changeRoomChangeVolume:(NSInteger)index;

-(void)openLocalAudio;

@end

NS_ASSUME_NONNULL_END
