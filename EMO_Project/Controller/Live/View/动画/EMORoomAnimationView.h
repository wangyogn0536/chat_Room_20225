//
//  EMORoomAnimationView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/8.
//

#import <UIKit/UIKit.h>
#import "EMOMovingLabelsView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomAnimationView : UIView

@property (nonatomic, strong) EMOMovingLabelsView *movingView;

- (void)bindDataAction:(EMORoomChatModel *)model;

@end

NS_ASSUME_NONNULL_END
