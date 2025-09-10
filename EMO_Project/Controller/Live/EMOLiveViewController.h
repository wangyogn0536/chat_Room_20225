//
//  EMOLiveViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOBaseLiveController.h"



NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveViewController : EMOBaseLiveController


//观众申请的麦位序号
@property (nonatomic, assign) NSInteger requestSeatIndex;

@property (nonatomic, copy) NSString *roomId;

@property (nonatomic, assign) BOOL isCreate;

///融云房间详情
@property (nonatomic, strong) RCVoiceRoomInfo   * roomInfo;


- (void)collectAction;

- (void)roomSvgGift:(EMORoomChatModel *)model;

- (void)invalidateTimer;

// 绑定UI信息
- (void)bindUI;

// 播放进场特效SVGA
- (void)playJoinPlayer:(EMOUserInfo *)model;
// 播放座驾SVGA
- (void)playSeatPlayer:(EMOUserInfo *)model;

-(void)endAnimation;
@end

NS_ASSUME_NONNULL_END
