//
//  EMOGiftModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/29.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGiftModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    type;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    id;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * static_url;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * name;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    price;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * animation_url;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    number;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    num;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * nickname;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * created_at;
/** 头像  */
@property (nonatomic, copy) NSString   * avatar;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    way;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    is_manghe;

/// <#statements#>
@property (nonatomic, copy) NSString   * rule;

@end

NS_ASSUME_NONNULL_END
