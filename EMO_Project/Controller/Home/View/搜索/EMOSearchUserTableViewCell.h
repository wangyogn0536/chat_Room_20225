//
//  EMOSearchUserTableViewCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMOSearchUserTableViewCellID = @"EMOSearchUserTableViewCellID";

@interface EMOSearchUserTableViewCell : EMOBaseTableCell

@property (nonatomic, strong) EMOUserInfo   * userModel;

@end

NS_ASSUME_NONNULL_END
