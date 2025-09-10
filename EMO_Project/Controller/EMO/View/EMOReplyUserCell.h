//
//  EMOReplyUserCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMOReplyUserCellID = @"EMOReplyUserCellID";

typedef void(^EMOReplyUserCellBlock)(NSIndexPath* index);

@interface EMOReplyUserCell : EMOBaseTableCell

@property(nonatomic,assign)BOOL showChat;

@property(nonatomic,copy)EMOReplyUserCellBlock chatActionBlock;

@end

NS_ASSUME_NONNULL_END
