//
//  EMOReveivingOrderViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOReveivingOrderViewController.h"

#import "EMOReveivingOrderChildVC.h"

@interface EMOReveivingOrderViewController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * childViews;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * titles;


@end

@implementation EMOReveivingOrderViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = @"接单中心";
    
    self.fd_prefersNavigationBarHidden = NO;

    self.view.backgroundColor = UIColor.clearColor;
//    [self setRightNavigationItem];
    self.titles = @[@"抢单",@"派单"].mutableCopy;
    self.childViews=[NSMutableArray array];
    for (int a=0; a<2; a++)
    {
        EMOReveivingOrderChildVC * vc =[EMOReveivingOrderChildVC new];
        vc.vcType=a;
        [self.childViews addObject:vc];
    }
    [self.view addSubview:self.titleView];
    [self.view addSubview:self.containerView];

    self.titleView.listContainer = self.containerView;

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
        
        JXCategoryIndicatorLineView *indicatorView = [[JXCategoryIndicatorLineView alloc] init];
        indicatorView.indicatorWidth =8;
        indicatorView.indicatorHeight=3;
        indicatorView.indicatorColor=FCOLOR(@"#916BFE");
        titleView.indicators = @[indicatorView];

        _titleView = titleView;
    }
    return _titleView;
}

- (JXCategoryListContainerView *)containerView{
    if (!_containerView) {
        JXCategoryListContainerView *conView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        conView.frame = FRAME(0, 40, KSCREEN_W, KSCREEN_H-kNavHeight-40);
        _containerView = conView;
    }
    return _containerView;
}
 


@end
