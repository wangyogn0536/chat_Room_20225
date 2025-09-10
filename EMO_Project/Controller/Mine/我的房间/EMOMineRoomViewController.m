//
//  EMOMineRoomViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOMineRoomViewController.h"

#import "EMOMinwRoomChildVC.h"

@interface EMOMineRoomViewController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * childViews;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * titles;


@end

@implementation EMOMineRoomViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = @"我的房间";
        self.fd_prefersNavigationBarHidden = NO;
    self.view.backgroundColor = WhiteColor;
    self.titles = @[@"收藏",@"我创建的房间",@"我管理的房间",@"最近访问"].mutableCopy;

    self.childViews=[NSMutableArray array];
    for (int a=0; a<4; a++)
    {
        EMOMinwRoomChildVC * vc =[EMOMinwRoomChildVC new];
        vc.vcType=a;
        [self.childViews addObject:vc];
    }
    self.titleView.listContainer = self.containerView;
    
}

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , KSCREEN_W, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#BEBEBE");
        titleView.titleSelectedColor   = FCOLOR(@"#333333");
        titleView.titleFont            = PFSCRegular (14);
        titleView.titleSelectedFont    = PFSCMedium(14);
        titleView.titles = self.titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 20;
        titleView.backgroundColor = WhiteColor;
        titleView.averageCellSpacingEnabled = YES;
        titleView.contentScrollViewClickTransitionAnimationEnabled = YES;
        titleView.defaultSelectedIndex = self.defaultIndex;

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

//返回列表的数量
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return self.childViews.count;
}
//根据下标index返回对应遵从`JXCategoryListContentViewDelegate`协议的列表实例
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childViews[index];
}

@end
