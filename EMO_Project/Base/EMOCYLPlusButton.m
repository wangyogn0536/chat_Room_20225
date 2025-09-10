//
//  EMOCYLPlusButton.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/29.
//

#import "EMOCYLPlusButton.h"

#import "EMOLiveRoomViewController.h"
@interface EMOCYLPlusButton () {
    CGFloat _buttonImageHeight;
}

@end

@implementation EMOCYLPlusButton

#pragma mark -
#pragma mark - Life Cycle


- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.titleLabel.textAlignment = NSTextAlignmentCenter;
        self.adjustsImageWhenHighlighted = NO;
    }
    return self;
}

//上下结构的 button
- (void)layoutSubviews {
    [super layoutSubviews];

    // 控件大小,间距大小
    // 注意：一定要根据项目中的图片去调整下面的0.7和0.9，Demo之所以这么设置，因为demo中的 plusButton 的 icon 不是正方形。
    CGFloat const imageViewEdgeWidth   = self.bounds.size.width * 0.7;
    CGFloat const imageViewEdgeHeight  = imageViewEdgeWidth;

    CGFloat const centerOfView    = self.bounds.size.width * 0.5;
    CGFloat const labelLineHeight = self.titleLabel.font.lineHeight;
    CGFloat const verticalMargin  = (self.bounds.size.height - labelLineHeight - imageViewEdgeHeight) * 0.5;

    // imageView 和 titleLabel 中心的 Y 值
    CGFloat const centerOfImageView  = verticalMargin + imageViewEdgeHeight * 0.5;
    CGFloat const centerOfTitleLabel = imageViewEdgeHeight  + verticalMargin * 2 + labelLineHeight * 0.5 + 5;

    //imageView position 位置
    self.imageView.bounds = CGRectMake(0, 0, imageViewEdgeWidth, imageViewEdgeHeight);
    self.imageView.center = CGPointMake(centerOfView, centerOfImageView);

    //title position 位置
    self.titleLabel.bounds = CGRectMake(0, 0, self.bounds.size.width, labelLineHeight);
    self.titleLabel.center = CGPointMake(centerOfView, centerOfTitleLabel);
}

#pragma mark -
#pragma mark - CYLPlusButtonSubclassing Methods

+ (id)plusButton {
    EMOCYLPlusButton *button = [[EMOCYLPlusButton alloc] init];
    UIImage *normalButtonImage = [UIImage imageNamed:@"EMO_room"];
    UIImage *hlightButtonImage = [UIImage imageNamed:@"EMO_room_selected"];
    [button setImage:normalButtonImage forState:UIControlStateNormal];
    [button setImage:[hlightButtonImage imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateHighlighted];
    [button setImage:[hlightButtonImage imageWithRenderingMode:UIImageRenderingModeAlwaysOriginal] forState:UIControlStateSelected];
    [button setTitle:@"聊天室" forState:UIControlStateNormal];
    [button setTitleColor:FCOLOR(@"#AAABBB") forState:UIControlStateNormal];
    [button setTitleColor:FCOLOR(@"#333333") forState:UIControlStateHighlighted];
    [button setTitleColor:FCOLOR(@"#333333") forState:UIControlStateSelected];

    button.titleLabel.font = PFSCRegular(10);
    [button setTintColor:  [UIColor colorWithRed:0/255.0f green:255/255.0f blue:189/255.0f alpha:1]];

    [button sizeToFit];
    
    
    //自定义宽度
    button.frame = CGRectMake(0.0, 0.0, 80, 60);

    return button;
}

#pragma clang diagnostic pop
#pragma mark - CYLPlusButtonSubclassing

+ (UIViewController *)plusChildViewController {
    EMOLiveRoomViewController *plusChildViewController = [[EMOLiveRoomViewController alloc] init];
    UIViewController *plusChildNavigationController = [[CYLBaseNavigationController alloc]
                                                   initWithRootViewController:plusChildViewController];
    return plusChildNavigationController;
}

+ (NSUInteger)indexOfPlusButtonInTabBar {
    return 2;
}

+ (CGFloat)multiplierOfTabBarHeight:(CGFloat)tabBarHeight {
    return  0.2;
}

+ (CGFloat)constantOfPlusButtonCenterYOffsetForTabBarHeight:(CGFloat)tabBarHeight {
    return (CYL_IS_IPHONE_X ? - 6 : 4);
}

//+ (NSString *)tabBarContext {
//    return NSStringFromClass([self class]);
//}
@end



