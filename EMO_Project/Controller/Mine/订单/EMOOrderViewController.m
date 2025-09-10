//
//  EMOOrderViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOOrderViewController.h"

#import "EMOOrderChildViewController.h"

@interface EMOOrderViewController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

@property(nonatomic, strong) UIButton   * statusBtn;

@property(nonatomic, assign) NSInteger  status;

/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * childViews;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * titles;


@end

@implementation EMOOrderViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = @"订单中心";
    
    self.fd_prefersNavigationBarHidden = NO;

    self.view.backgroundColor = UIColor.clearColor;
    
    if (!CheckArrayNull(USER.info.skill_info))
    {
        USER.info.orderStatus=1;
        [self setRightNavigationItem];

    }else
    {
        USER.info.orderStatus=2;
    }
    self.titles = @[@"待开始",@"进行中",@"已完成",@"已取消"].mutableCopy;
    self.childViews=[NSMutableArray array];
    for (int a=0; a<4; a++)
    {
        EMOOrderChildViewController * vc =[EMOOrderChildViewController new];
        vc.status=a;
        [self.childViews addObject:vc];
    }

    [self.view addSubview:self.titleView];
    [self.view addSubview:self.containerView];

    self.titleView.listContainer = self.containerView;

}
//select_man
//select_woman
- (void)setRightNavigationItem{
    UIBarButtonItem * rightBtn = [[UIBarButtonItem alloc] init];
    UIView *view = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 51, 23)];
    UIButton *button = [UIButton buttonWithType:UIButtonTypeCustom];
    button.frame = view.bounds;
//    [button setImage:IMAGE(@"老板") forState:UIControlStateNormal];
//    [button setImage:IMAGE(@"陪玩") forState:UIControlStateSelected];
    [button setImage:IMAGE(@"陪玩") forState:UIControlStateNormal];
    [button setImage:IMAGE(@"老板") forState:UIControlStateSelected];

    [button addTarget:self action:@selector(rightBarButtonItemClicked:) forControlEvents:UIControlEventTouchUpInside];
    self.statusBtn=button;
    [view addSubview:button];
    rightBtn.customView = view;
    self.navigationItem.rightBarButtonItem = rightBtn;
}
-(void)rightBarButtonItemClicked:(UIButton *)sender
{
    sender.selected=!sender.selected;
    if (sender.selected)
    {
        USER.info.orderStatus=2;
    }else
    {
        USER.info.orderStatus=1;
    }
    EMO_NOTIFICATION_OBJ(EMOOrderChildViewController.class, EMORYActionEventOrderRefresh, @{});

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
