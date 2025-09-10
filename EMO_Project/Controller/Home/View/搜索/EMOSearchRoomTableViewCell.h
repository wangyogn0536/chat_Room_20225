//
//  EMOSearchRoomTableViewCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMOSearchRoomTableViewCellID = @"EMOSearchRoomTableViewCellID";

@interface EMOSearchRoomTableViewCell : EMOBaseTableCell

@property (nonatomic, strong) EMOHomeRoomModel   * roomModel;

@end

NS_ASSUME_NONNULL_END
