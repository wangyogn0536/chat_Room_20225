//
//  EMOCharmController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOCharmController.h"
#import "EMOCharmChildVC.h"

@interface EMOCharmController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

@property (nonatomic, assign) NSInteger    selectIndex;

/* titles **/
@property (nonatomic, copy) NSArray   * titles;

@end

@implementation EMOCharmController

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , KSCREEN_W, 44)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"929292");
        titleView.titleSelectedColor   = FCOLOR(@"#141414");
        titleView.titleFont            = PFSCMedium(14);
        titleView.titleSelectedFont    = PFSCBold(16);
        titleView.titles = _titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.titleLabelZoomEnabled   = YES;
        titleView.backgroundColor = UIColor.whiteColor;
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
    self.navigationItem.title = @"魅力值明细";
    _titles = @[@"收入记录",@"提现记录",@"兑换记录"];
    
    for (NSInteger i=0; i<3; i++) {
        
        EMOCharmChildVC *vc = EMOCharmChildVC.new;
        vc.event = i;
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




@end
