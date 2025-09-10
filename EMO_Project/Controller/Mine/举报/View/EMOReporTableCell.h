//
//  EMOReporTableCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOReporTableCell : EMOBaseTableCell

@property (nonatomic, copy) NSString   * titleStr;
/** id  */
@property (nonatomic, assign) NSInteger    user_id;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    room_id;
@property (nonatomic, strong) EMOUserInfo   * userModel;

@end

NS_ASSUME_NONNULL_END
