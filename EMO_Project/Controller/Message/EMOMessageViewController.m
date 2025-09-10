//
//  EMOMessageViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/25.
//

#import "EMOMessageViewController.h"

#import "EMOMessagChildViewController.h"

#import "EMOPositiveViewController.h"

#import "EMOAddressBookVC.h"



@interface EMOMessageViewController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;

@property (nonatomic, strong) JXCategoryListContainerView *listContainerView;

/* 内容VC **/
@property (nonatomic, copy) NSArray   * childsVC;

@property (nonatomic, strong) UIButton * searchBtn;

@property (nonatomic, strong) UIButton * rankingBtn;


@end

@implementation EMOMessageViewController

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.view.backgroundColor = WhiteColor;

    self.childsVC = @[EMOMessagChildViewController.new,EMOAddressBookVC.new,EMOPositiveViewController.new];
    
    self.titleView.listContainer = self.listContainerView;

    [self.view addSubview:self.listContainerView];

    [self.view addSubview:self.searchBtn];
    
    [self.view addSubview:self.rankingBtn];
    
    [self.searchBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-5);
        make.top.mas_equalTo(kStatusBarHeight);
        make.height.width.mas_equalTo(40);
    }];
    
    [self.rankingBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.searchBtn .mas_left);
        make.top.mas_equalTo(kStatusBarHeight);
        make.height.width.mas_equalTo(40);
    }];

}


#pragma mark action

- (void)buttonAction:(UIButton *)sender{
    if (sender.tag == 1) {
        EMO_NOTIFICATION_OBJ(EMOMessagChildViewController.class, EMOActionEventChatClear, @{});
        EMOTabbarController *vc = (EMOTabbarController *)RootVC;
        [vc clearUnreadCount];
    }else if (sender.tag == 2){
        UIViewController *vc = [NSClassFromString(@"EMOSarchRoomViewController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:vc animated:YES];
    }
}

#pragma mark Delegate
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childsVC[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return 3;
}
/*
@param categoryView categoryView对象
@param index 选中的index
*/
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index;{
}


#pragma mark lazying
- (UIButton *)rankingBtn
{
    if (!_rankingBtn)
    {
        _rankingBtn= [UIButton buttonWithImage:@"清理"];
        
        [_rankingBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        _rankingBtn.tag = 1;
    }
    return _rankingBtn;
}
- (UIButton *)searchBtn
{
    if (!_searchBtn)
    {
        _searchBtn= [UIButton buttonWithImage:@"home_search"];
        
        [_searchBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        _searchBtn.tag = 2;
    }
    return _searchBtn;
}



// 分页菜单视图
- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,kStatusBarHeight , 200, 44)];
        titleView.delegate             = self;
        titleView.titleFont=PFSCRegular(16);
        titleView.titleSelectedFont=PFSCMedium(18);
        titleView.titleColor=FCOLOR(@"#666666");
        titleView.titleSelectedColor=FCOLOR(@"#333333");
        titleView.titles=@[@"消息",@"联系人",@"正能量"];
        titleView.cellSpacing = 15;
        titleView.backgroundColor = UIColor.clearColor;
        [self.view addSubview:titleView];
        
        JXCategoryIndicatorImageView *lineView = [[JXCategoryIndicatorImageView alloc] init];
        [lineView.indicatorImageView setImage:IMAGE(@"indicator")];
        lineView.indicatorImageViewSize=CGSizeMake(24, 3.5);
                
        titleView.indicators                  = @[lineView];
        
        _titleView = titleView;
    }
    return _titleView;
}


// 列表容器视图
- (JXCategoryListContainerView *)listContainerView {
    if (!_listContainerView) {
        _listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        _listContainerView.frame = FRAME(0, kNavHeight, KSCREEN_W, KSCREEN_H-kTabBarHeight-kNavHeight);
        _listContainerView.backgroundColor = UIColor.clearColor;
        _listContainerView.scrollView.backgroundColor = UIColor.clearColor;
        _listContainerView.listCellBackgroundColor = UIColor.clearColor;
//        _listContainerView.scrollView.scrollEnabled = NO;
    }
    return _listContainerView;
}

@end
