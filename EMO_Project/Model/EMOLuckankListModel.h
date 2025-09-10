//
//  EMOLuckankListModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/3.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLuckankListModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * icon;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * nickname;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    number;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * time;

@property (nonatomic, copy) NSString   * static_url;

@end

NS_ASSUME_NONNULL_END
