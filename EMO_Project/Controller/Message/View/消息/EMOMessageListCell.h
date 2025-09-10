//
//  EMOMessageListCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMOMessageListCellID = @"EMOMessageListCellID";

@interface EMOMessageListCell : EMOBaseTableCell

@property (nonatomic, assign) NSInteger orderNum;

///订单数据
@property (nonatomic, strong) id contentModel;


@end

NS_ASSUME_NONNULL_END
