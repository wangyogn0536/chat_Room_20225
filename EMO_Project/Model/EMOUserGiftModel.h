//
//  EMOUserGiftModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/1.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserGiftModel : EMOBaseModel

/** 是否获得  */
@property (nonatomic, assign) BOOL    is_received;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    number;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    id;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * animation;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    price;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * name;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * icon;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * msg;

@property (nonatomic, copy) NSString   * static_url;
@property (nonatomic, copy) NSString   * animation_url;

@property (nonatomic, copy) NSString   * type;

@property (nonatomic, copy) NSString   * get_readme;

@end

NS_ASSUME_NONNULL_END
