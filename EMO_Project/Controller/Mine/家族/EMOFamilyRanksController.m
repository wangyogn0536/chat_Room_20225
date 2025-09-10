//
//  EMOFamilyRanksController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOFamilyRanksController.h"
#import "EMOFamliyRankListChildVC.h"

@interface EMOFamilyRanksController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,YBPopupMenuDelegate>
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;
/// 日、周、月
@property (nonatomic, strong) NSArray *titles;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * actions;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;
@end

@implementation EMOFamilyRanksController

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0,KSCREEN_W, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#666666");
        titleView.titleSelectedColor   = FCOLOR(@"#333333");
        titleView.titleFont            = PFSCMedium (14);
        titleView.titleSelectedFont    = PFSCBold(17);
        titleView.titles = self.titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 0;
        titleView.backgroundColor = RGBS(0xffffff, .1);
        titleView.cellWidth = 70;
        titleView.yy_radius = 20;
        titleView.averageCellSpacingEnabled = YES;

        // 初始化指示器视图
        JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
        indicatorImageView.indicatorImageView.image = IMAGE(@"EMO_room_img_32");
        indicatorImageView.indicatorImageViewSize = CGSizeMake(70, 40);
        titleView.indicators = @[indicatorImageView];

        UIView *view = [UIView new];
        view.frame = FRAME(0, 10, KSCREEN_W, 40);
        [view addSubview:titleView];

        [self.view addSubview:view];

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

- (NSArray *)titles {
    if (!_titles) {
        _titles = @[@"总榜",@"日榜",@"周榜",@"月榜",@"上周榜"];
    }
    return _titles;
}
-(void)dealloc
{
    self.fd_prefersNavigationBarHidden = YES;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.fd_prefersNavigationBarHidden = NO;

    self.navigationItem.title=@"公会厅排行";
    for (NSInteger i = 0; i < self.titles.count; i++) {
        EMOFamliyRankListChildVC *vc = EMOFamliyRankListChildVC.new;
        vc.type = i;
        vc.guild_id=self.guild_id;
        [self.dataArr addObject:vc];
    }

    self.titleView.listContainer = self.containerView;

    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(58);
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

    self.selectIndex = index;
    
}

@end
