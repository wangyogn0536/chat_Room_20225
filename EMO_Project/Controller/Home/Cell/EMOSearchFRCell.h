//
//  EMOSearchFRCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSearchFRCell : EMOBaseTableCell

/** <#statements#>  */
@property (nonatomic, strong) EMOAccountModel   * userModel;
/** <#statements#>  */
@property (nonatomic, strong) EMOHomeRoomModel   * roomModel;

@end

NS_ASSUME_NONNULL_END
