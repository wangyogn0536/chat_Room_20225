//
//  EMOFamilyModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/22.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN
@class EMOFamilyUserModel;

@interface EMOFamilyModel : EMOBaseModel

/** 人数  */
@property (nonatomic, assign) NSInteger    number;
/** 家族头像  */
@property (nonatomic, copy) NSString   * img_url;

///族长头像
@property (nonatomic, copy) NSString   * avatar;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    sort;

@property (nonatomic, assign) NSInteger    user_id;

@property (nonatomic, assign) NSInteger    familyId;
/** 会长昵称  */
@property (nonatomic, copy) NSString   * nickname;

/** 是否是成员  */
@property (nonatomic, assign) BOOL    chengyuan;
/** 火爆值  */
@property (nonatomic, assign) NSInteger    heat;
/** 是否是会长  */
@property (nonatomic, assign) BOOL    huizhang;
/** 家族名称  */
@property (nonatomic, copy) NSString   * name;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * notice;
/** 有没有加入或退出信息  */
@property (nonatomic, assign) BOOL    status;


@end

@interface EMOFamilyUserModel : EMOBaseModel

@property (nonatomic, copy) NSString   * nickname;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    sex;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    birth;
/** 贵族名称  */
@property (nonatomic, copy) NSString   * grade;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * img;

@property (nonatomic, assign) NSInteger    user_id;

@property (nonatomic, assign) NSInteger    familyUserId;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    uid;

@property (nonatomic, assign) NSInteger    isHost;

@end

NS_ASSUME_NONNULL_END
