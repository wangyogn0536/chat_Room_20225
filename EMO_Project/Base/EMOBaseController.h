//
//  EMOBaseController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol EMOControllerDelegate <NSObject>

@optional

- (void)_controllerSelect:(id)view index:(NSInteger)index;

@end

@interface EMOBaseController : UIViewController

@property (nonatomic, weak) id <EMOControllerDelegate>    delegate;

/* tableview 样式 */
@property(nonatomic, assign) UITableViewStyle    tbStyle;
/* table view **/
@property (nonatomic, strong) UITableView   * tbView;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * dataArr;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    page;

/** <#statements#>  */
@property (nonatomic, assign) CGFloat    topHeght;

- (void)showEmpty:(NSString *)title;
- (void)hiddenEmpty;

- (void)backBtnClick;
/// 导航栏底部增加阴影

-(void)hbdbarShadowHidden;

/**
 跳转到下一页面
 
 @param vc 需跳转的页面
 */
- (void)pushViewController:(UIViewController *)vc;

- (void)pushWithName:(NSString *)name;

- (void)pushWithName:(NSString *)name params:(NSDictionary *)params;


@end

NS_ASSUME_NONNULL_END
