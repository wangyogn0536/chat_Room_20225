//
//  EMOSarchRoomViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/25.
//

#import "EMOSarchRoomViewController.h"

#import "EMOSearchNavView.h"

#import "EMOSearchChilidViewController.h"

@interface EMOSarchRoomViewController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

@property(nonatomic,strong)EMOSearchNavView * navView;

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * childViews;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * titles;

@property (nonatomic, assign) NSInteger   * selectIndex;

@end

@implementation EMOSarchRoomViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];

}
- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    
    [self.navView becomeFirstResponder];
}

- (void)viewDidLoad {
    [super viewDidLoad];

    [self.view addSubview:self.navView];
    
    self.navView.sd_layout
    .leftEqualToView(self.view)
    .rightEqualToView(self.view)
    .topEqualToView(self.view)
    .heightIs(kNavHeight);

    self.view.backgroundColor=FCOLOR(@"#F0F0F0");

    self.titles = @[@"房间",@"用户"].mutableCopy;

    NSMutableArray * array =[NSMutableArray array];
    for (int a=0; a<self.titles.count; a++)
    {
        EMOSearchChilidViewController * vc =[EMOSearchChilidViewController new];
        vc.type = a;
        [array addObject:vc];
    }
    self.childViews=array.mutableCopy;
    [self.view addSubview:self.titleView];
    [self.view addSubview:self.containerView];

    self.titleView.listContainer = self.containerView;

    [self EMOAddNotifiCationEvent];

    self.selectIndex=0;
}
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventRecordToSearch) {

        NSString * searchStr =param[@"searchStr"];
    
        self.navView.textStr=searchStr;
        [self.navView resignFirstResponder];
        NSDictionary *dict =@{@"searchStr":KIFISNULL(searchStr),@"selectIndex":IntToString(self.selectIndex)};
        EMO_NOTIFICATION_OBJ(EMOSearchChilidViewController.class, EMOActionEventRecordToSearch,dict);

    }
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
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index
{
    self.selectIndex=index;
}
- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,kNavHeight, KSCREEN_W, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#BEBEBE");
        titleView.titleSelectedColor   = FCOLOR(@"#333333");
        titleView.titleFont            = PFSCRegular (15);
        titleView.titleSelectedFont    = PFSCMedium(15);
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
        conView.frame = FRAME(0, kNavHeight+40, KSCREEN_W, KSCREEN_H-kNavHeight-40);
        _containerView = conView;
    }
    return _containerView;
}

- (EMOSearchNavView *)navView
{
    if (!_navView)
    {
        _navView=[[EMOSearchNavView alloc]init];
        WS(weakSelf);
        _navView.searchActionBlock = ^(NSString * _Nonnull searchStr) {
            NSDictionary *dict =@{@"searchStr":KIFISNULL(searchStr),@"selectIndex":IntToString(weakSelf.selectIndex)};
            EMO_NOTIFICATION_OBJ(EMOSearchChilidViewController.class, EMOActionEventRecordToSearch,dict);
        };
    }
    return _navView;
}


@end
