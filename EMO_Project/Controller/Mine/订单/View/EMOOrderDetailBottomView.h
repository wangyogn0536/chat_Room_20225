//
//  EMOOrderDetailBottomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN
typedef void(^EMOOrderDetailBottomViewBlock)(NSString * opertionStr);

@interface EMOOrderDetailBottomView : EMOBaseView

@property(strong,nonatomic)EMOOrderModel * orderModel;

@property(copy,nonatomic)EMOOrderDetailBottomViewBlock actionBlock;

@end

NS_ASSUME_NONNULL_END
