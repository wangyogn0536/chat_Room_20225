//
//  EMOKuoLieGameCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMOKuoLieGameCellID = @"EMOKuoLieGameCellID";


@interface EMOKuoLieGameCell : EMOBaseTableCell

@property(nonatomic,strong)NSArray * gameArray;
@end

NS_ASSUME_NONNULL_END
