//
//  EMORoomDetailModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/31.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomDetailModel : EMOBaseModel

/**   */
@property (nonatomic, copy) NSString   * created_at;
@property (nonatomic, copy) NSString   * operate_nickname;
@property (nonatomic, copy) NSString   * content;
@property (nonatomic, copy) NSString   * nickname;
@property (nonatomic, assign) NSInteger    user_id;
@property (nonatomic, copy) NSString   * operated_uid;

// 打赏部分
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    number;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * collect_nickname;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    price;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * gift_name;
@property (nonatomic, copy) NSString   * give_nickname;
@property (nonatomic, copy) NSString   * icon;


@end

NS_ASSUME_NONNULL_END
