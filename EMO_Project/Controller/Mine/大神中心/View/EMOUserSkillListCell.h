//
//  EMOUserSkillListCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOUserSkillListCellBlock)(NSIndexPath *path);


static NSString *const EMOUserSkillListCellID = @"EMOUserSkillListCellID";

@interface EMOUserSkillListCell : EMOBaseTableCell

@property(copy,nonatomic)EMOUserSkillListCellBlock actionBlock;

@end

NS_ASSUME_NONNULL_END
