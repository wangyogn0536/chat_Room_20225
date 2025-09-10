//
//  EMORoomMicsView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOBaseView.h"
#import "EMORoomUserMicView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomMicsView : EMOBaseView

///房主座位
@property (nonatomic, strong, readonly) EMORoomUserMicView   * managerMicView;

@property (nonatomic, strong) NSArray   * wheatUserArray;


///界面初始
- (void)showAllMicWithTemplate:(EMORoomTemplateType)roomTemplate;

- (void)showAllMicList:(NSMutableArray *)mics withTemplate:(NSInteger)roomTemplate;

//房主在线状态 1离开 0在线
- (void)hostUserLeave:(BOOL)state;
// GIF 图展示
- (void)mikeGifShowAction:(NSDictionary *)resultDic;

// 说话
- (void)playSpeakShowSVGAAction;


// 魅力值操作
- (void)charmChange:(BOOL)isOpen;
// 更新魅力值
- (void)changeWheatCharm:(NSString *)value;
// 清除魅力值
- (void)cleanCharmAction;


//绑定房主信息
- (void)bindRoomHostUserDetail:(EMOUserInfo *)userInfo;

// 绑定麦位信息
- (void)bindMicsUserDetail:(NSMutableArray *)micArr;

- (void)bindMicsSingleUserDetail:(RCVoiceSeatInfo *)seatInfo wheat:(NSInteger)wheat;
// 上麦
- (void)upWheatAction:(EMOUserInfo *)userInfo;

// 下麦
- (void)downWheatAction:(EMOUserInfo *)userInfo;
-(void)downWheatWithUserId:(NSString *)userId;
// 抱下麦
- (void)baoDownWheatAction:(NSInteger)wheat;

// 锁麦
- (void)lockWheatAction:(EMOWheatList *)list;

// 魅力值操作
- (void)charmChange:(BOOL)isOpen wheat:(NSInteger)wheat;

// 更新魅力值
- (void)changeWheatCharm:(NSString *)value wheat:(NSInteger)wheat;

// 清除魅力值
- (void)cleanCharmAction:(NSInteger)wheat;

// 开始倒计时
- (void)downSecondAction:(NSInteger)wheat second:(NSInteger)second;

// 取消定时器
- (void)cancelSecondAction:(NSInteger)wheat;

// 麦克风操作
- (void)mikeOpenOrCloseAction:(EMOWheatList *)list;

// GIF 图展示
- (void)mikeGifShowAction:(EMOUserInfo *)userInfo result:(NSDictionary *)resultDic;

// 说话播放声波
- (void)playSpeakShowSVGAAction:(NSInteger)user_id;

// 更新麦上用户信息
- (void)updateMicMessage:(EMOUserInfo *)userInfo wheat:(NSInteger)wheat;


-(void)showHostManagerSeat:(BOOL)isShow;

@end

NS_ASSUME_NONNULL_END
