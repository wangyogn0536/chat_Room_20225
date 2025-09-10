//
//  EMOBannerModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/20.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOBannerModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    id;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    sort;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    status;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    type;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    area;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * title;
/** 图片地址  */
@property (nonatomic, copy) NSString   * cover;
/** 跳转链接  */
@property (nonatomic, copy) NSString   * url;

/** 图片地址  */
@property (nonatomic, copy) NSString   * cover_url;
/** 跳转链接  */
@property (nonatomic, copy) NSString   * jump_address;

@end

NS_ASSUME_NONNULL_END
