//
//  EMOBannedModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/31.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOBannedModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    op_user_id;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    bannedId;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * out_nickname;
@property (nonatomic, copy) NSString   * reason;
@property (nonatomic, copy) NSString   * op_avatar;
@property (nonatomic, copy) NSString   * out_avatar;
@property (nonatomic, copy) NSString   * created_at;
@property (nonatomic, copy) NSString   * op_nickname;
@property (nonatomic, assign) NSInteger     out_user_id;
@property (nonatomic, copy) NSString   * screenshot;
@property (nonatomic, copy) NSString   * expire_time;

@end

NS_ASSUME_NONNULL_END
