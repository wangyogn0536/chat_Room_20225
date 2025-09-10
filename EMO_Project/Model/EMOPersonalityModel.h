//
//  EMOPersonalityModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMOListModel;
@interface EMOPersonalityModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    cid;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * cid_name;
/** <#statements#>  */
@property (nonatomic, copy) NSArray <EMOListModel *>  * list;

@end

@interface EMOListModel : EMOBaseModel

@property (nonatomic, assign) NSInteger    id;
@property (nonatomic, assign) NSInteger    is_select;
@property (nonatomic, copy) NSString   * name;
@property (nonatomic, assign) NSInteger    cid;

@end

NS_ASSUME_NONNULL_END
