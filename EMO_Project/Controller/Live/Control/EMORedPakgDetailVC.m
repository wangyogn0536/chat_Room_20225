//
//  EMORedPakgDetailVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMORedPakgDetailVC.h"
#import "EMORedPakgDetailChildVC.h"

@interface EMORedPakgDetailVC ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

/* titles **/
@property (nonatomic, copy) NSArray   * titles;

@end

@implementation EMORedPakgDetailVC

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME((KSCREEN_W-320)/2,0 , 320, 34)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#929292");
        titleView.titleSelectedColor   = FCOLOR(@"#141414");
        titleView.titleFont            = PFSCMedium (14);
        titleView.titleSelectedFont    = PFSCBold(15);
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
    self.navigationItem.title = @"红包明细";
    _titles = @[@"收到红包",@"发出红包"];
    
    for (NSInteger i=0; i<2; i++) {
        EMORedPakgDetailChildVC *vc = EMORedPakgDetailChildVC.new;
        vc.isSend = i;
        [self.dataArr addObject:vc];

    }
    
    self.titleView.listContainer = self.containerView;
    
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(34);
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
