//
//  EMOOfficialUnionCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOOfficialUnionCell : EMOBaseTableCell
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UILabel *otherLab;

@end

NS_ASSUME_NONNULL_END
