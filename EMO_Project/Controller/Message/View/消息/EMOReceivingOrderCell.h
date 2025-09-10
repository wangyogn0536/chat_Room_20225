//
//  EMOReceivingOrderCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN
typedef void(^EMOReceivingOrderCellBlock)(EMOOrderModel * orderModel,NSString * opertionStr);


static NSString *const EMOReceivingOrderCellID = @"EMOReceivingOrderCellID";

@interface EMOReceivingOrderCell : EMOBaseTableCell

@property(nonatomic,assign)NSInteger vcType;

@property (nonatomic, strong) EMOOrderModel  *orderModel;

@property(nonatomic,copy)EMOReceivingOrderCellBlock touchActionBlock;

@end

NS_ASSUME_NONNULL_END
