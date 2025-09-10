//
//  EMOHomeController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOHomeController.h"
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


@interface EMOHomeController ()<GKPageScrollViewDelegate, WMPageControllerDataSource, WMPageControllerDelegate,GKWBPageViewControllDelegate>

///* 标题导航 */
//@property(nonatomic, strong) JXCategoryTitleView   * titleView;
//
//@property (nonatomic, strong) JXCategoryListContainerView *listContainerView;

@property(nonatomic ,strong)EMOPartyHeadView * headerView;

@property (nonatomic, strong) GKPageScrollView          *pageScrollView;

@property (nonatomic, strong) EMOPageViewController    *pageVC;
@property (nonatomic, strong) UIView                    *pageView;

@property (nonatomic, strong) NSMutableArray                   *titles;


/* 内容VC **/
@property (nonatomic, copy) NSMutableArray   * childsVC;

/* 连麦背景 **/
//@property (nonatomic, strong) UIImageView   * micImageView;


@property (nonatomic, strong) UIImageView   * bgImageView;

@property (nonatomic, strong) UIButton * searchBtn;
@property (nonatomic, strong) UILabel   *titleLabel;
@property (nonatomic, strong) UIButton * rankingBtn;
@property (nonatomic, strong) UIButton * homeBtn;

@property(nonatomic ,strong)EMOCreatRoomFloatingView * floatView;

@property(nonatomic ,strong)NSMutableArray * topArray;

@end

@implementation EMOHomeController

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
        
    [self getEmojiListRequest];
        
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    USER.isCanReceive=YES;
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.bgImageView];
    [self.bgImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.mas_equalTo(UIEdgeInsetsMake(0, 0, 0, 0));
    }];
    
//    [self.view addSubview:self.titleLabel];
//
//    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.mas_equalTo(16);
//        make.height.mas_equalTo(40);
//        make.top.mas_equalTo(kStatusBarHeight);
//    }];

//    [self.view addSubview:self.rankingBtn];
//
//    [self.rankingBtn mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.right.mas_equalTo(-15);
//        make.centerY.mas_equalTo(self.titleLabel);
//        make.height.width.mas_equalTo(37);
//
//    }];
//
//    [self.view addSubview:self.homeBtn];
//
//    [self.homeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.right.mas_equalTo(self.rankingBtn.mas_left).offset(0);
//        make.centerY.mas_equalTo(self.rankingBtn);
//        make.height.width.mas_equalTo(37);
//
//    }];

//    [self.view addSubview:self.searchBtn];
//    
//    [self.searchBtn mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.right.mas_equalTo(-16);
//        make.left.mas_equalTo(16);
//        make.top.mas_equalTo(kNavHeight);
//        make.height.mas_equalTo(42);
//    }];


    [self.view addSubview:self.pageScrollView];
    
    [self.pageScrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view).insets(UIEdgeInsetsMake(0, 0, 0, 0));
    }];

//    self.headerView.frame = CGRectMake(0, 0, self.view.frame.size.width, (KSCREEN_W-40)/2+20);
    self.headerView.frame = CGRectMake(0, 0, self.view.frame.size.width, 0);
    self.headerView.hidden = YES;
    
    self.pageScrollView.ceilPointHeight = 0;

    self.pageVC.menuItemWidth = self.view.frame.size.width / 4.0f - 20;

    [self.pageScrollView reloadData];

    self.pageVC.menuActionBlock = ^(BOOL isList) {
        NSLog(@"menuActionBlock_%d",YES);
        EMO_NOTIFICATION_OBJ(EMORecommendChildVC.class, EMOActionEventHomeListChange, @{});
    };
    [self requestHomeBanner];

    [self getChannelRequest];
    [self EMOAddNotifiCationEvent];
    
}
- (void)viewWillLayoutSubviews {
    [super viewWillLayoutSubviews];
    
}

- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param
{
    if (event==EMOActionEventSwitchTabVC)
    {
        NSInteger  index =[param[@"index"] integerValue];
        
//        [self.titleView selectItemAtIndex:index];
    }
}

- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"0"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
         
            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.headerView.listArr = banners.mutableCopy;
        }
    }];
}
//新厅推荐
- (void)requestXTRoomList{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_room_new_room param:@{} succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.topArray=[NSMutableArray arrayWithArray:datas];
        }
//        [weakSelf.tableView reloadData];
    }];
}


- (void)getChannelRequest{
    WS(weakSelf);
    
    [EMONetWork emo_get:api_channel_list param:@{@"type":@"1"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data))
        {
            weakSelf.dataArr = [EMOHomeChannelModel mj_objectArrayWithKeyValuesArray:response.data];
            EMOHomeChannelModel *model = EMOHomeChannelModel.new;
            model.name = @"热门";
            EMORecommendChildVC *view = [[EMORecommendChildVC alloc]init];
            view.model = model;
            view.type = 100;

            [weakSelf.childsVC addObject:view];
            [weakSelf.titles addObject:model.name];
            
            for (int i=0; i<weakSelf.dataArr.count; i++) {
                
                EMOHomeChannelModel *model = weakSelf.dataArr[i];
                
                EMORecommendChildVC *view = [[EMORecommendChildVC alloc]init];
                view.model = model;

                [weakSelf.childsVC addObject:view];
                
                [weakSelf.titles addObject:model.name];
            }
            [weakSelf.pageVC reloadData];

            weakSelf.pageScrollView.horizontalScrollViewList = @[weakSelf.pageVC.scrollView];
            [weakSelf.pageScrollView reloadData];
            
        }
    }];
    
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

-(void)creatOrSortViewAction:(BOOL)isCreat
{
    EMOCreatRoomView *creatRoomView = [[EMOCreatRoomView alloc]initWithFrame:RootVC.view.bounds];
    [RootVC.view addSubview:creatRoomView];
    [creatRoomView startAnimation];
}

#pragma mark action

- (void)buttonAction:(UIButton *)sender{
    if (sender.tag == 1) {
        
        UIViewController *vc = [NSClassFromString(@"EMORanksController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:vc animated:YES];

    }else if (sender.tag == 2){
        if (EMOLiveManager.shared.roomIdStr.length >0)
        {
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            EMOCreatRoomView *creatRoomView = [[EMOCreatRoomView alloc]initWithFrame:RootVC.view.bounds isChooseModel:NO];
            [RootVC.view addSubview:creatRoomView];
            [creatRoomView startAnimation];
        }
    }else if (sender.tag == 3){
        UIViewController *vc = [NSClassFromString(@"EMOSarchRoomViewController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:vc animated:YES];
    }
}

#pragma mark Delegate
#pragma mark - GKPageScrollViewDelegate
- (UIView *)headerViewInPageScrollView:(GKPageScrollView *)pageScrollView {
    return self.headerView;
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

- (CGRect)pageController:(WMPageController *)pageController preferredFrameForMenuView:(WMMenuView *)menuView {
    return CGRectMake(0, 0, self.view.frame.size.width, 40.0f);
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

#pragma mark lazying

- (UILabel *)titleLabel {
    if (!_titleLabel) {
        _titleLabel = [UILabel labelWithText:@"首页" font:PFSCMedium(18) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLabel;
}

- (UIButton *)rankingBtn
{
    if (!_rankingBtn)
    {
        _rankingBtn= [UIButton buttonWithImage:@"home_2"];
        
        [_rankingBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        _rankingBtn.tag = 1;
    }
    return _rankingBtn;
}
- (UIButton *)homeBtn
{
    if (!_homeBtn)
    {
        _homeBtn= [UIButton buttonWithImage:@"home_3"];
        
        [_homeBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        _homeBtn.tag = 2;
    }
    return _homeBtn;
}


- (UIButton *)searchBtn
{
    if (!_searchBtn)
    {
        _searchBtn= [UIButton buttonWithImage:@"home_4"];
        
        [_searchBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        _searchBtn.tag = 3;
    }
    return _searchBtn;
}



//- (UIImageView *)micImageView{
//    if (!_micImageView) {
//        _micImageView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_home_11")];
//        _micImageView.hidden = YES;
//        _micImageView.contentMode = 2;
//        [self.view addSubview:_micImageView];
//    }
//    return _micImageView;
//}

- (UIImageView *)bgImageView
{
    if (!_bgImageView)
    {
        _bgImageView=[UIImageView new];
        _bgImageView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImageView.image=IMAGE(@"home_1");
    }
    return _bgImageView;
}
- (EMOCreatRoomFloatingView *)floatView
{
    if (!_floatView) {
        _floatView = [[EMOCreatRoomFloatingView alloc]initWithFrame:FRAME(KSCREEN_W-45, (KSCREEN_H)/2 +60, 45, 45)];
        WS(weakSelf);
        [_floatView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf creatOrSortViewAction:YES];
        }];
    }
    return _floatView;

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

- (EMOPartyHeadView *)headerView {
    if (!_headerView) {
        _headerView = [[EMOPartyHeadView alloc] initWithFrame:CGRectMake(0, 0, KSCREEN_W, 203)];
    }
    return _headerView;
}

- (EMOPageViewController *)pageVC {
    if (!_pageVC) {
        _pageVC = [[EMOPageViewController alloc] init];
        _pageVC.dataSource = self;
        _pageVC.delegate = self;
        _pageVC.scrollDelegate = self;

//        _pageVC.scrollView.gk_openGestureHandle = YES;
        
        // 菜单属性
        _pageVC.menuItemWidth = self.view.frame.size.width / 4.0f;
        
        _pageVC.titleSizeNormal     = 14.0f;
        _pageVC.titleSizeSelected   = 16.0f;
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
