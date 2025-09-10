//
//  EMOSheetAnimationView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSheetAnimationView : EMOBaseView

//需创建view
@property (nonatomic,strong) UIView * mainView;
@property (nonatomic,assign) CGFloat hiddenHeight;
//触摸无反应
@property (nonatomic,assign) BOOL touchNoRespod;
@property (nonatomic,assign) BOOL isLeft;

- (void)startAnimation;

- (void)closeView;

- (void)closeLeftView;

- (void)startLeftAnimation;

@end

NS_ASSUME_NONNULL_END
