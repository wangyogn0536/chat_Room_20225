//
//  EMOCycleView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/10.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOCycleView : EMOBaseView

/** 圆环颜色  */
@property (nonatomic, strong) UIColor   * color;

- (void)drawProgress:(CGFloat )progress;

@end

NS_ASSUME_NONNULL_END
