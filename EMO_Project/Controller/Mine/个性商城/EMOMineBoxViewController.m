//
//  EMOMineBoxViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOMineBoxViewController.h"


#import "EMOMineBoxChildViewController.h"

@interface EMOMineBoxViewController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,EMOControllerDelegate>
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

@property (nonatomic, strong) NSMutableArray   * childViews;
@property (nonatomic, strong) NSMutableArray   * titles;

@end

@implementation EMOMineBoxViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.navigationItem.title = @"我的背包";
    
    self.fd_prefersNavigationBarHidden = NO;

    [self setRightNavigationItem];

    self.view.backgroundColor = FCOLOR(@"#f0f0f0");

    [self hbdbarShadowHidden];
    self.childViews = @[].mutableCopy;
    self.titles = @[].mutableCopy;
    self.titles = @[@"麦位框",@"进场秀",@"座驾"].mutableCopy;
    self.childViews = @[].mutableCopy;

    for (int a=0; a<self.titles.count; a++)
    {
        EMOMineBoxChildViewController * vc =EMOMineBoxChildViewController.new;
        vc.index=a;
        [self.childViews addObject:vc];
    }
    self.titleView.listContainer = self.containerView;
}


- (void)setRightNavigationItem{
    UIBarButtonItem * rightBtn = [[UIBarButtonItem alloc] init];
    UIView *view = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 49, 30)];
    UIButton *button = [UIButton buttonWithTitle:@"商城" titleColor:@"#333333" font:PFSCRegular(15)];
    button.frame = view.bounds;
    [button addTarget:self action:@selector(rightBarButtonItemClicked:) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:button];
    rightBtn.customView = view;
    self.navigationItem.rightBarButtonItem = rightBtn;
}
-(void)rightBarButtonItemClicked:(UIButton *)sender
{
    [self.navigationController popViewControllerAnimated:YES];
//    [self pushWithName:@"EMOShopMainViewController"];
}

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , KSCREEN_W, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#666666");
        titleView.titleSelectedColor   = FCOLOR(@"#916BFE");
        titleView.titleFont            = PFSCMedium (14);
        titleView.titleSelectedFont    = PFSCBold(16);
        titleView.titles = self.titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 20;
        titleView.backgroundColor = WhiteColor;
        titleView.averageCellSpacingEnabled = NO;
        titleView.contentScrollViewClickTransitionAnimationEnabled = YES;
        [self.view addSubview:titleView];
        _titleView = titleView;
    }
    return _titleView;
}

- (JXCategoryListContainerView *)containerView{
    if (!_containerView) {
        JXCategoryListContainerView *conView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        conView.frame = FRAME(0, 40, KSCREEN_W, KSCREEN_H-kNavHeight-40);
        [self.view addSubview:conView];
        _containerView = conView;
    }
    return _containerView;
}
 
#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}


//返回列表的数量
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return self.childViews.count;
}
//根据下标index返回对应遵从`JXCategoryListContentViewDelegate`协议的列表实例
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childViews[index];
}

@end
