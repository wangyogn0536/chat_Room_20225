//
//  EMOWXPayModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOWXPayModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * appid;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * partnerid;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * prepayid;
/** <#statements#>  */
@property (nonatomic, assign) UInt32 timestamp;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * noncestr;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * package;
@property (nonatomic, copy) NSString   * sign;


@end

NS_ASSUME_NONNULL_END
