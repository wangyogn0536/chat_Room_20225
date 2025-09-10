//
//  EMOAddressBookVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOAddressBookVC.h"
#import "EMOAddressBookChildVC.h"

@interface EMOAddressBookVC ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

@property (nonatomic, assign) NSInteger    selectIndex;

/* titles **/
@property (nonatomic, copy) NSArray   * titles;


@end

@implementation EMOAddressBookVC

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , 190, 54)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#929292");
        titleView.titleSelectedColor   = FCOLOR(@"#916BFE");
        titleView.titleFont            = PFSCMedium (14);
        titleView.titleSelectedFont    = PFSCBold(14);
        titleView.titles = _titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 0;
        titleView.backgroundColor = UIColor.whiteColor;

        titleView.defaultSelectedIndex = self.defaultSelectedIndex;
        
        UIView *view = [UIView new];
        view.frame = FRAME(0, 0, KSCREEN_W, 54);
        view.backgroundColor = UIColor.whiteColor;
        [self.view addSubview:view];
        
        [self.view addSubview:titleView];
        _titleView = titleView;
    }
    return _titleView;
}

- (JXCategoryListContainerView *)containerView{
    if (!_containerView) {
        JXCategoryListContainerView *conView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        [self.view addSubview:conView];
        _containerView = conView;
    }
    return _containerView;
}
 
- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"好友";
    _titles = @[@"好友",@"关注",@"粉丝"];
    
    for (NSInteger i=1; i<4; i++) {
        EMOAddressBookChildVC *vc = EMOAddressBookChildVC.new;
        vc.type = i;
        [self.dataArr addObject:vc];
 
        
    }
    
    self.titleView.listContainer = self.containerView;
    
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    

        
}


//返回列表的数量
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return self.dataArr.count;
}
//根据下标index返回对应遵从`JXCategoryListContentViewDelegate`协议的列表实例
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.dataArr[index];
}

/**
@param categoryView categoryView对象
@param index 选中的index
*/
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    self.navigationItem.title = _titles[index];
}


- (UIView *)listView{
    return self.view;
}


@end
