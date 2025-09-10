//
//  EMOOrderDetailViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOOrderDetailViewController : EMOBaseController

@property(nonatomic,strong)NSString * orderId;

@property(nonatomic,assign)NSInteger  orderStatus;

@end

NS_ASSUME_NONNULL_END
