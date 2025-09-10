//
//  EMOReceiveTalkView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/1.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOReceiveTalkViewBlock)(void);

@interface EMOReceiveTalkView : EMOBaseView


@property (nonatomic, strong) id currentCallSection;

-(void)startAnimation;
- (void)closeView;

@end

NS_ASSUME_NONNULL_END
