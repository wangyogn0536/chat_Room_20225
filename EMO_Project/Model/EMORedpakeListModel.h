//
//  EMORedpakeListModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/18.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORedpakeListModel : EMOBaseModel

/** 红包的ID  */
@property (nonatomic, assign) NSInteger    redpakg_id;
/** 红包的类型  1金币 2积分  */
@property (nonatomic, assign) NSInteger    type;
/** 数量  */
@property (nonatomic, assign) NSInteger    num;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * desc;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * created_at;


@end

NS_ASSUME_NONNULL_END
