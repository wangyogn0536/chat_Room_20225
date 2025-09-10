//
//  EMOMainEditUserInfoCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMainEditUserInfoCell : EMOBaseTableCell

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    sex;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * nickname;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * autograph;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    voice_time;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * voice_sign;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * img_list;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * birth;
@property (nonatomic, copy) NSString   * city;
@property (nonatomic, copy) NSString   * province;

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isEdit;

@end

NS_ASSUME_NONNULL_END
