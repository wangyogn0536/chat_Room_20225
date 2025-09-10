//
//  EMOOrderShowView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOOrderShowViewBlock)(NSString * titleStr);

@interface EMOOrderShowView : EMOBaseView

@property (nonatomic, strong) EMOOrderModel *dataModel;

@property(nonatomic,copy)EMOOrderShowViewBlock  tapActionBlock;

@end

NS_ASSUME_NONNULL_END
