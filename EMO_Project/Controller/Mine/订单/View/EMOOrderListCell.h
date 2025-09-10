//
//  EMOOrderListCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOOrderListCellBlock)(EMOOrderModel * orderModel,NSString * opertionStr);
static NSString *const EMOOrderListCellID = @"EMOOrderListCellID";

@interface EMOOrderListCell : EMOBaseTableCell

@property (nonatomic, strong) EMOOrderModel  *orderModel;

@property(nonatomic,copy)EMOOrderListCellBlock touchActionBlock;
@end

NS_ASSUME_NONNULL_END
