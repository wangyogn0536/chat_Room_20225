//
//  EMOLotteryModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/27.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLotteryModel : EMOBaseModel

/** 每个奖励的key  后台抽中礼物根据对应key 判断就行 */
@property (nonatomic, assign) NSInteger    key_id;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * icon;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * name;
/** //奖励类型 1礼物 2装扮 3金币  */
@property (nonatomic, assign) NSInteger    reward_type;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    price;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    reward_time;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    reward_id;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    number;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * created_at;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * reward_name;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    day;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * nickname;

@property (nonatomic, copy) NSString   * notice;

@end

NS_ASSUME_NONNULL_END
