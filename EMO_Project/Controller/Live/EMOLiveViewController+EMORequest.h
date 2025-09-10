//
//  EMOLiveViewController+EMORequest.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/27.
//

#import "EMOLiveViewController.h"

typedef void (^charmValuesBlock)(NSDictionary * _Nullable charmDic);

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveViewController (EMORequest)

// 获取房间详情
- (void)getRoomDetailRequest:(dispatch_block_t)succ;
// 获取房间用户
- (void)getRoomUserListRequest;
///获取麦位用户信息
-(void)getSeatUserInfo:(NSString *)userIds;
///本地麦位用户集合是否包含该用户
-(BOOL)wheatUserListIsHaveUser:(NSInteger)userId;
///本地麦位用户集合获取该用户信息
-(EMOUserInfo *)wheatUserListGetUser:(NSInteger)userId;

///本地麦位用户集合删除该用户信息
-(void)wheatUserListRemoveOutUser:(NSInteger)userId;
///更新指定用户的本地麦位 魅力值信息
-(void)updateWheatUserCharmInfoWith:(NSInteger)userId charmNum:(NSInteger)charm;

// 获取贡献总榜
- (void)requestRoomRankList;

// 点击麦位
- (void)didSelectMicAction:(RCVoiceSeatInfo *)micModel;

// 收藏房间
- (void)collectRoomAction;

// 退出房间
- (void)exitRoomAction;

// 关闭房间
- (void)closeRoomAction;

// 关闭、开启公屏
- (void)screenCloseRequest:(NSInteger)type;

// 房间上下麦
- (void)userUpperAndLowerWheat:(NSInteger)wheat isDownSeat:(BOOL)isDown;


// 清除魅力值
- (void)clearWheatCharmValue:(EMOWheatList *)wheat;


// 打开魅力值统计
- (void)openWheatCharmValue:(NSInteger)way;

// 关闭魅力值
- (void)closeWheatCharmValue:(NSInteger)way; 

// 赠送礼物
- (void)sendGiftAction:(NSDictionary *)param giftType:(EMORoomGiftType)type model:(EMOGiftModel *)model succ:(charmValuesBlock)succ;

// 一键清空 赠送礼物
- (void)sendGiftAction:(NSDictionary *)param succ:(charmValuesBlock)succ;

// 申请上麦
- (void)applyUpWheatRequest:(NSInteger)way;

// 处理抱人上麦
- (void)auditApplyWheatRequest:(NSInteger)user_id;

// 获取banner
- (void)bannerListRequest;

// 查看用户资料卡
- (void)lookRoomUserCardRequest:(NSInteger)user_id;

// 抢口令红包
- (void)qiangKouLingRed:(NSDictionary *)dict;

// 砸蛋礼物缓存
- (void)requestLotteryInfo;

- (void)sheetAction:(NSArray *)titles user:(EMOWheatList *)list;

// action 操作
- (void)action:(NSString *)title user:(RCVoiceSeatInfo *)list;

// 二维码活动
- (void)allMicClickRequest:(NSInteger)eid back:(charmValuesBlock)callBack;


///用户管理模块 用户点击事件
- (void)sheetUserAction:(NSArray *)titles user:(EMOUserInfo *)user;

-(void)showWheatView;

///清除房间密码
-(void)clearRoomPassword;
@end

NS_ASSUME_NONNULL_END
