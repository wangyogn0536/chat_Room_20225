//
//  EMOYuJianTalkViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/29.
//

#import "EMOBaseController.h"

typedef NS_ENUM(NSInteger, RCRTCCallStatus) {
    /*!
     正在呼出
     */
    RCRTCCallStatus_Dialing = 1,

    /*!
     通话中
     */
    RCRTCCallStatus_Active = 2,

    RCRTCCallStatus_End = 2
};

NS_ASSUME_NONNULL_BEGIN

@interface EMOYuJianTalkViewController : EMOBaseController

@property(nonatomic,strong)NSString * currentTypeStr;

@property(nonatomic,strong)EMOOrderModel * orderModel;
@property(nonatomic,assign)BOOL isBoss;

@property(nonatomic,assign)RCRTCCallStatus status;

@end

NS_ASSUME_NONNULL_END
