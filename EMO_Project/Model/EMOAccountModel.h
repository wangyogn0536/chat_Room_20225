//
//  EMOAccountModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMOIMSDKModel;
@class EMOSkillModel;
@class EMONotifyConfigModel;
@interface EMOAccountModel : EMOBaseModel

+ (instancetype)shareUser;
/** info  */
@property (nonatomic, strong) EMOAccountModel   * info;

@property (nonatomic, strong) EMOAccountModel   * user_info;
///匹配单角标
@property (nonatomic, assign) NSInteger    talkOrderNum;

@property (nonatomic, assign) NSInteger    transfer_status;

/** 是否可以接受纸条 */
@property (nonatomic, assign) BOOL    isCanReceive;

/** 小纸条接收状态。yes：可以接收 NO：想静静  */
@property (nonatomic, assign) BOOL  emoReceverStatus;

/** 是否在房间内   0 不在  1 在 */
@property (nonatomic, assign) NSInteger    inRoom;

///订单列表是否需要刷新
@property (nonatomic, assign) BOOL  orderNeedRefresh;
///订单页面类型。1 陪玩 2 老板
@property (nonatomic, assign) NSInteger  orderStatus;

/** 用户token  */
@property (nonatomic, copy) NSString   * token;
/** 用户im的票据  */
@property (nonatomic, copy) NSString   * user_sig;
/** 用户ID  */
@property (nonatomic, assign) NSInteger    user_id;
/** 是否为新用户 yes 是  */
@property (nonatomic, assign) BOOL    is_new;
/** 用户头像  */
@property (nonatomic, copy) NSString   * avatar;
/** 用户昵称  */
@property (nonatomic, copy) NSString   * nickname;
/** 1 男 2女  */
@property (nonatomic, assign) NSInteger    sex;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    age;
/** 贵族图标  */
@property (nonatomic, copy) NSString   * noble_img;
/** 等级图标  */
@property (nonatomic, copy) NSString   * medal_url;

/// 是否实名认证
@property (nonatomic, assign) NSInteger    is_real_name;

@property (nonatomic, copy) NSString   * im_token;


/** IM 配置信息  */
@property (nonatomic, strong) EMOIMSDKModel   * im_config;

@property (nonatomic, strong) EMOIMSDKModel   * im_info;

@property (nonatomic, copy) NSArray <EMOSkillModel *>  * skill_info;

@property (nonatomic, strong) EMONotifyConfigModel   * nofity_yujian;

@property (nonatomic, assign) BOOL    show_center;

+ (void)saveUerInfo:(NSDictionary *)userInfo;

// 清空个人信息
+ (void)cleanUserInfoMessage;
// 获取个人信息
+ (EMOAccountModel *)getUserInfo;

@end

@interface EMOIMSDKModel : EMOBaseModel

// IM相关
/** 前缀  */
@property (nonatomic, copy) NSString   * prefix;
@property (nonatomic, copy) NSString   * token;

@property (nonatomic, copy) NSString   * app_key;


/** app_id  */
@property (nonatomic, copy) NSString   * sdk_app_id;
/** app_密钥  */
@property (nonatomic, copy) NSString   * secret_key;
/** 管理员  */
@property (nonatomic, copy) NSString   * identifier;
/** 大群ID  */
@property (nonatomic, copy) NSString   * group_id;

@end



NS_ASSUME_NONNULL_END
