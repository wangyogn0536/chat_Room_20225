//
//  EMOGameAnimationView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/18.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGameAnimationView : EMOBaseView

//需创建view
@property (nonatomic,strong) UIView * mainView;
@property (nonatomic,assign) CGFloat hiddenHeight;
//触摸无反应
@property (nonatomic,assign) BOOL touchNoRespod;

/** <#statements#>  */
@property (nonatomic, copy) void(^closeViewBlock) (void);

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

///转盘类型。0 幸运。1 超级
@property (nonatomic, assign) NSInteger    zpType;

@property (nonatomic,strong) NSString * gameTitle;

- (void)startAnimation;

- (void)closeView;

@property (nonatomic, assign) BOOL    isAnimation;

@end

NS_ASSUME_NONNULL_END
