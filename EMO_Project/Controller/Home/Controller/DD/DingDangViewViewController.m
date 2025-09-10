//
//  DingDangViewViewController.m
//  EMO_Project
//
//  Created by 有事明天说 on 2025/9/10.
//

#import "DingDangViewViewController.h"
#import "EMOKuoLieViewController.h"
#import "EMOPartyViewController.h"
#import "EMOYuJianViewController.h"

#import "EMOMineRoomViewController.h"

#import "EMORecreationVC.h"

#import "EMORecommendChildVC.h"
#import "EMOUserAuthPopView.h"

#import "EMOCreatRoomFloatingView.h"

#import "EMOPartyHeadView.h"

#import "EMOCreatRoomView.h"

#import "WMPageController.h"

#import <GKPageScrollView/GKPageScrollView.h>
#import "EMOPageViewController.h"
#import "DDDTViewController.h"
#import "DDPTViewController.h"
#import "EMOHomeController.h"
@interface DingDangViewViewController () <GKPageScrollViewDelegate, WMPageControllerDataSource, WMPageControllerDelegate,GKWBPageViewControllDelegate>
@property (weak, nonatomic) IBOutlet UIView *bgView;

@property (nonatomic, strong) GKPageScrollView          *pageScrollView;

@property (nonatomic, strong) EMOPageViewController    *pageVC;

@property (nonatomic, strong) UIView                    *pageView;

@property (nonatomic, strong) NSMutableArray                   *titles;
/* 内容VC **/
@property (nonatomic, copy) NSMutableArray   * childsVC;
@end

@implementation DingDangViewViewController
- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
        
    [self getEmojiListRequest];
        
}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self.bgView addSubview:self.pageScrollView];
    [self.pageScrollView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.edges.equalTo(self.bgView).insets(UIEdgeInsetsMake(0, 0, 0, 0));
        make.edges.equalTo(self.bgView).insets(UIEdgeInsetsMake(44, 0, 0, 0 ));

    }];
    
    self.pageScrollView.ceilPointHeight = 0;
    self.pageVC.menuItemWidth = kScreenWidth /2;
    [self.pageScrollView reloadData];

    self.pageVC.menuActionBlock = ^(BOOL isList) {
        NSLog(@"menuActionBlock_%d",isList);
        EMO_NOTIFICATION_OBJ(EMORecommendChildVC.class, EMOActionEventHomeListChange, @{});
    };

    DDDTViewController * VC1 = [[DDDTViewController alloc] init];
    EMOHomeController * VC2 = [[EMOHomeController alloc] init];
    [self.childsVC addObject:VC1];
    [self.childsVC addObject:VC2];
    [self.titles addObject:@"大厅"];
    [self.titles addObject:@"派对"];
    [self.pageVC reloadData];

    [self EMOAddNotifiCationEvent];
}


//搜索
- (IBAction)searchBtnClick:(UIButton *)sender {
    UIViewController *vc = [NSClassFromString(@"EMOSarchRoomViewController") new];
    vc.hidesBottomBarWhenPushed = YES;
    [self.navigationController pushViewController:vc animated:YES];
}
//排行榜
- (IBAction)bangdanBtnClck:(UIButton *)sender {
    UIViewController *vc = [NSClassFromString(@"EMORanksController") new];
    vc.hidesBottomBarWhenPushed = YES;
    [self.navigationController pushViewController:vc animated:YES];

}

// 获取表情包
- (void)getEmojiListRequest{
    
    [EMONetWork emo_get:api_emoji_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            NSArray * emojiArr =response.data[@"list"];
            
            NSData *data = [NSKeyedArchiver archivedDataWithRootObject:emojiArr];

            [USERDEFAULTS setObject:data forKey:EMO_EMOJI];
            [USERDEFAULTS synchronize];
        }
    }];
    
}

#pragma mark - GKPageScrollViewDelegate
- (UIView *)headerViewInPageScrollView:(GKPageScrollView *)pageScrollView{
    

    return nil;
}

- (UIView *)pageViewInPageScrollView:(GKPageScrollView *)pageScrollView {
    return self.pageView;
}

- (NSArray<id<GKPageListViewDelegate>> *)listViewsInPageScrollView:(GKPageScrollView *)pageScrollView {
    return self.childsVC;
}

- (void)pageScrollViewReloadCell:(GKPageScrollView *)pageScrollView {
    [self.pageVC reloadData];
}
- (void)mainTableViewDidScroll:(UIScrollView *)scrollView isMainCanScroll:(BOOL)isMainCanScroll
{
    
}
#pragma mark - WMPageControllerDataSource
- (NSInteger)numbersOfChildControllersInPageController:(WMPageController *)pageController {
    return self.childsVC.count;
}

- (NSString *)pageController:(WMPageController *)pageController titleAtIndex:(NSInteger)index {
    return self.titles[index];
}

- (UIViewController *)pageController:(WMPageController *)pageController viewControllerAtIndex:(NSInteger)index {
    return self.childsVC[index];
}

// 调整菜单视图的frame，让标题区域更紧凑贴合「大厅」「派对」两个按钮
- (CGRect)pageController:(WMPageController *)pageController preferredFrameForMenuView:(WMMenuView *)menuView {
    return CGRectMake(10, 10, 200, 40);
}

- (CGRect)pageController:(WMPageController *)pageController preferredFrameForContentView:(WMScrollView *)contentView {
    CGFloat maxY = CGRectGetMaxY([self pageController:pageController preferredFrameForMenuView:pageController.menuView]);
    if (self.pageScrollView.pageView) {
        return CGRectMake(0, maxY, self.view.frame.size.width, self.pageScrollView.pageView.frame.size.height - maxY);
    }else {
        return CGRectMake(0, maxY, self.view.frame.size.width, self.view.frame.size.height - maxY - self.pageScrollView.ceilPointHeight);
    }
}

#pragma mark - WMPageControllerDelegate
- (void)pageController:(WMPageController *)pageController didEnterViewController:(__kindof UIViewController *)viewController withInfo:(NSDictionary *)info {
    
    NSLog(@"加载数据");
}
#pragma mark - UIScrollViewDelegate
- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
}


- (NSMutableArray *)childsVC
{
    if (!_childsVC)
    {
        _childsVC =[NSMutableArray array];
    }
    return _childsVC;
}

- (NSMutableArray *)titles
{
    if (!_titles)
    {
        _titles =[NSMutableArray array];
    }
    return _titles;
}

- (GKPageScrollView *)pageScrollView {
    if (!_pageScrollView) {
        _pageScrollView = [[GKPageScrollView alloc] initWithDelegate:self];
        _pageScrollView.mainTableView.backgroundColor = KClearColor;
        _pageScrollView.allowListRefresh = YES;
        _pageScrollView.showInFooter = YES;
        _pageScrollView.lazyLoadList = NO;
        
    }
    return _pageScrollView;
}
- (EMOPageViewController *)pageVC {
    if (!_pageVC) {
        _pageVC = [[EMOPageViewController alloc] init];
        _pageVC.dataSource = self;
        _pageVC.delegate = self;
        _pageVC.scrollDelegate = self;
        _pageVC.menuViewLayoutMode = WMMenuViewLayoutModeLeft;
        // 菜单属性
//        _pageVC.menuItemWidth = 100.f;
        _pageVC.automaticallyCalculatesItemWidths = YES;
        _pageVC.itemMargin = 20.0f;
        _pageVC.titleSizeNormal     = 22.0f;
        _pageVC.titleSizeSelected   = 28.0f;
        _pageVC.titleColorNormal    = FCOLOR(@"#FFFFFF");
        _pageVC.titleColorSelected  = FCOLOR(@"#FFFFFF");
        
        // 调皮效果
        _pageVC.progressViewIsNaughty       = YES;
    }
    return _pageVC;
}
- (UIView *)pageView {
    if (!_pageView) {
        [self addChildViewController:self.pageVC];
        [self.pageVC didMoveToParentViewController:self];
        
        _pageView = self.pageVC.view;
    }
    return _pageView;
}
@end
