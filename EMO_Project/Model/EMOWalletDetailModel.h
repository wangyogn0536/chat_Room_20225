//
//  EMOWalletDetailModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOWalletDetailModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * price;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * coin;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * pay_time;
/** 提现单号  */
@property (nonatomic, copy) NSString   * order_no;
/** 提现金额  */
@property (nonatomic, copy) NSString   * amount;
/** 实际到账金额  */
@property (nonatomic, copy) NSString   * money;
/** 手续费  */
@property (nonatomic, copy) NSString   * fee;
/** 提现状态 0处理中 1已完成  2已拒绝（拒绝原因msg字段）  */
@property (nonatomic, copy) NSString   * status;
/** 拒绝原因  */
@property (nonatomic, copy) NSString   * msg;
/** 提现时间  */
@property (nonatomic, copy) NSString   * created_at;
/** 处理时间  */
@property (nonatomic, copy) NSString   * updated_at;

/** <#statements#>  */
@property (nonatomic, copy) NSString    * num;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    type;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * desc;
/** <#statements#>  */
//@property (nonatomic, copy) NSString   * pay_time;

@end

NS_ASSUME_NONNULL_END
