//
//  EMOSuperRoundResultView.h
//  iOS_Project
//
//  Created by 张维 on 2021/11/24.
//

#import "EMOBaseAlertView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSuperRoundResultView : EMOBaseAlertView

- (instancetype)initResult:(NSMutableArray *)result totlaPrice:(NSInteger)totlaPrice;

/** 再来一次  */
@property (nonatomic, copy) void(^onceAgainBlock) (void);

@end

NS_ASSUME_NONNULL_END
