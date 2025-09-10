//
//  EMOUserTJCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMOUserTJCellID = @"EMOUserTJCellID";

typedef void(^EMOUserTJCellBlock)(EMOHomeRoomModel * model);
@interface EMOUserTJCell : EMOBaseTableCell

@property (nonatomic, copy) EMOUserTJCellBlock  roomActionBlock;

@property (nonatomic, strong) NSArray   * dataArray;

@end

NS_ASSUME_NONNULL_END
