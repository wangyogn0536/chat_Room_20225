//
//  EMOHomeChannelModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/20.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOHomeChannelModel : EMOBaseModel

@property (nonatomic, copy) NSString  * channleId;
@property (nonatomic, copy) NSString  * icon_url;
@property (nonatomic, copy) NSString  * label_url;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * created_at;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * updated_at;
/** <#statements#>  */
/** <#statements#>  */
@property (nonatomic, copy) NSString   * img_in;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * img_out;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * name;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    status;


@end

NS_ASSUME_NONNULL_END
