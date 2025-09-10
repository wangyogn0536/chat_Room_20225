//
//  EMOEditUserIndividualityVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/24.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOEditUserIndividualityVC : EMOBaseController

/** <#statements#>  */
@property (nonatomic, copy) void(^saveAutographBack) (NSString *autograph);

@end

NS_ASSUME_NONNULL_END
