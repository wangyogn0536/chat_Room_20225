//
//  EMOUserBindModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMOAccountBindModel;
@class EMOBindModel;
@class EMORealAuthModel;

@interface EMOUserBindModel : EMOBaseModel

/** 是否设置密码  */
@property (nonatomic, assign) BOOL    is_password;
/** 是否绑定手机  */
@property (nonatomic, assign) BOOL    is_mobile;
/** 是否实名认证  0未实名  1认证成功   2认证失败   3审核中  */
@property (nonatomic, assign) NSInteger    is_real_name;
/** 第三方登录qq是否绑定  */
@property (nonatomic, assign) BOOL    is_oauth_qq;
/** 第三方登录微信是否绑定  */
@property (nonatomic, assign) BOOL    is_oauth_weixin;
/** 第三方登录苹果是否绑定  */
@property (nonatomic, assign) BOOL    is_oauth_apple;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * mobile;
/** <#statements#>  */
@property (nonatomic, strong) EMORealAuthModel   * real_auth;

@end

@interface EMORealAuthModel : EMOBaseModel

/** 认证的姓名  */
@property (nonatomic, copy) NSString   * real_name;
/** 身份证号  */
@property (nonatomic, copy) NSString   * id_card;
/** 身份证正面  */
@property (nonatomic, copy) NSString   * idcard_just;
/** 身份证反面  */
@property (nonatomic, copy) NSString   * idcard_back;
/** 拒绝原因  */
@property (nonatomic, copy) NSString   * msg;

@end

@interface EMOAccountBindModel : EMOBaseModel

/** 提现支付宝信息是否绑定  */
@property (nonatomic, assign) BOOL    is_tx_alipay;
/** 提现微信信息是否绑定  */
@property (nonatomic, assign) BOOL    is_tx_weixin;

@property (nonatomic, strong) EMOBindModel   * tx_alipay_info;

@property (nonatomic, strong) EMOBindModel   * tx_weixin_info;

@property (nonatomic, strong) EMOBindModel   * tx_default_info;



@end

@interface EMOBindModel : EMOBaseModel


@property (nonatomic, copy) NSString   * name;
@property (nonatomic, copy) NSString   * account;
@property (nonatomic, assign) BOOL   is_default;
@property (nonatomic, assign) NSInteger   type;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    id;

@end



NS_ASSUME_NONNULL_END
