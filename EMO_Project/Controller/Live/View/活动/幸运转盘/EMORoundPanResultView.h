//
//  EMORoundPanResultView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOBaseAlertView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoundPanResultView : EMOBaseAlertView

- (instancetype)initResult:(NSMutableArray *)result totlaPrice:(NSInteger)totlaPrice;

/** 再来一次  */
@property (nonatomic, copy) void(^onceAgainBlock) (void);

@property (nonatomic, copy) void(^closeBlock) (void);

@end

NS_ASSUME_NONNULL_END
