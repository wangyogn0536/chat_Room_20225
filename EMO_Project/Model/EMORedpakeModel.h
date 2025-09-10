//
//  EMORedpakeModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORedpakeModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;
@property (nonatomic, copy) NSString   * nickname;
@property (nonatomic, copy) NSString   * lock_pwd;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    id;


@property (nonatomic, assign) NSInteger    lock;

// 1金币 
@property (nonatomic, assign) NSInteger    type;

/** 3已过期 2来晚了 0成功  */
@property (nonatomic, assign) NSInteger    status;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    num;

/** //手气 0普通 1最佳  2最差  */
@property (nonatomic, assign) NSInteger    luck;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * time;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    send_num;

/** 已领取份数  */
@property (nonatomic, assign) NSInteger    receive_num;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * room_name;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * created_at;

@end

NS_ASSUME_NONNULL_END
