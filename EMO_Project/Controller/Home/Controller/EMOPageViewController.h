//
//  EMOPageViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "WMPageController.h"

NS_ASSUME_NONNULL_BEGIN
@protocol GKWBPageViewControllDelegate <NSObject>

- (void)pageScrollViewWillBeginScroll;
- (void)pageScrollViewDidEndedScroll;

@end

typedef void(^EMOPageMenuBlock)(BOOL isList);

@interface EMOPageViewController : WMPageController

@property (nonatomic, copy) EMOPageMenuBlock   menuActionBlock;

@property (nonatomic, weak) id<GKWBPageViewControllDelegate> scrollDelegate;

@end

NS_ASSUME_NONNULL_END
