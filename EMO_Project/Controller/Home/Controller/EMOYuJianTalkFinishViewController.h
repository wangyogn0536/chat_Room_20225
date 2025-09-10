//
//  EMOYuJianTalkFinishViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOYuJianTalkFinishViewController : EMOBaseController

@property(nonatomic,strong)EMOOrderModel * orderModel;

@property(nonatomic,assign)BOOL isBoss;

@property(nonatomic,strong)NSString * currentTypeStr;

@end

NS_ASSUME_NONNULL_END
