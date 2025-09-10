//
//  EMOCustomModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/5.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOCustomModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   *type;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger   num;

- (EMOIChatCustomType)customType;

@end

NS_ASSUME_NONNULL_END
