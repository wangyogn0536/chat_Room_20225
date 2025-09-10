//
//  EMONobleBottomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMONobleBottomViewBlock)(void);

@interface EMONobleBottomView : EMOBaseView

@property(nonatomic,copy)EMONobleBottomViewBlock buyBlock;

@property (nonatomic, strong) EMONobleModel *model;

@end

NS_ASSUME_NONNULL_END
