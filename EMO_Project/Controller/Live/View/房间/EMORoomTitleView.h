//
//  EMORoomTitleView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/31.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomTitleView : EMOBaseView

- (void)start;

- (void)stop;

- (void)doCustomAnimation;

@property (nonatomic,strong) NSString *title;

@end

NS_ASSUME_NONNULL_END
