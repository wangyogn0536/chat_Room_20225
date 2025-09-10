//
//  EMOChatMessageModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseModel.h"

#import "EMOYujianCardModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOChatMessageModel : EMOBaseModel

@property (nonatomic, strong) EMOUserInfo   * fromUserInfo;

@property (nonatomic, strong) EMOUserInfo   * toUserInfo;

@property (nonatomic, strong) EMOGiftModel   * giftModel;

@property (nonatomic, strong) EMOYujianCardModel   * yujianModel;

/** 发送内容  */
@property (nonatomic, strong) NSString   * content;

@property (nonatomic, strong) NSString   * noteIdStr;

@property (nonatomic, strong) NSString   * noteSendTime;

/** 发送opt标识  */
@property (nonatomic, strong) NSString   * opt;

/// 收礼用户列表
@property (nonatomic, strong) NSArray *receivers;

@end

NS_ASSUME_NONNULL_END
