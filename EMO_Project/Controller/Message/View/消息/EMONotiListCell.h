//
//  EMONotiListCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMONotiListCellID = @"EMONotiListCellID";

@interface EMONotiListCell : EMOBaseTableCell

@property (nonatomic, strong) EMOSystemModel  *model;

@end

NS_ASSUME_NONNULL_END
