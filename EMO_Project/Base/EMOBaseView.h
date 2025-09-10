//
//  EMOBaseView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol EMOBaseViewDelegate <NSObject>

@optional

- (void)_viewSelect:(id)view index:(NSInteger)index;
- (void)_viewSelect:(id)view obj:(id)obj index:(NSInteger)index;

@end

@interface EMOBaseView : UIView

/** delegate  */
@property (nonatomic, weak) id<EMOBaseViewDelegate>    delegate;

/* vc **/
@property (nonatomic, strong) UIViewController   * controller;

/** 页数  */
@property (nonatomic, assign) NSInteger   page;

/** dataArr  */
@property (nonatomic, strong) NSMutableArray   * dataArr;

- (void)showEmpty:(NSString *)title;
- (void)hiddenEmpty;

- (void)autoEndRefreshAndHideTableFooterView:(UIScrollView *)scrollView isFailure:(BOOL)isFailure sizeCount:(NSInteger)sizeCount resultListCount:(NSInteger)listCount;
@end

NS_ASSUME_NONNULL_END
