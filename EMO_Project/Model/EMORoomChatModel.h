//
//  EMORoomChatModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomChatModel : EMOBaseModel
//发送人的信息
@property (nonatomic, strong) EMOUserInfo   * fromUserInfo;
//被操作用户的信息
@property (nonatomic, strong) EMOUserInfo   * toUserInfo;

/** 礼物  */
@property (nonatomic, strong) EMOGiftModel   * giftInfo;

/** 砸蛋  */
@property (nonatomic, strong) EMOGiftModel   * lotteryInfo;

/** <#statements#>  */
@property (nonatomic, strong) EMOLotteryModel   * roomLotteryInfo;

/** 发送内容  */
@property (nonatomic, strong) NSString   * content;

/** 发送opt标识  */
@property (nonatomic, strong) NSString   * opt;

/** 是否收藏  */
@property (nonatomic, assign) NSInteger    is_collect;

/** RoomID  */
@property (nonatomic, strong) EMORoomModel    *roomInfo;

/// 收礼用户列表
@property (nonatomic, strong) NSArray *receivers;

///** <#statements#>  */
//@property (nonatomic, strong) EMORedpakeModel   * redpakgInfo;

- (EMOIMMSGType)imType;

@end

NS_ASSUME_NONNULL_END
