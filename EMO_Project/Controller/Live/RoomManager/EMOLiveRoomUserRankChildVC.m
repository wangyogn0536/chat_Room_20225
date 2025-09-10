//
//  EMOLiveRoomUserRankChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/3.
//

#import "EMOLiveRoomUserRankChildVC.h"

#import "EMOLiveRoomUserRankListVC.h"

@interface EMOLiveRoomUserRankChildVC ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;


@end

@implementation EMOLiveRoomUserRankChildVC

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
        self.view.backgroundColor = UIColor.clearColor;
        
        for (NSInteger i=0; i<3; i++) {
            
            EMOLiveRoomUserRankListVC *vc = EMOLiveRoomUserRankListVC.new;
            vc.index = _index;
            vc.type = i;
            [self.dataArr addObject:vc];

        }
        
        self.titleView.listContainer = self.containerView;
        
        [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.mas_equalTo(0);
            make.top.mas_equalTo(36);
        }];

}

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , 210, 30)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#ffffff");
        titleView.titleSelectedColor   = FCOLOR(@"#916BFE");
        titleView.titleFont            = PFSCRegular (16);
        titleView.titleSelectedFont    = PFSCRegular(16);
        titleView.titles = @[@"日榜",@"周榜",@"总榜"];
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 0;
        titleView.cellWidth = 70;
        titleView.backgroundColor = UIColor.clearColor;

        titleView.cellBackgroundUnselectedColor = UIColor.clearColor;
        titleView.cellBackgroundSelectedColor = FCOLOR(@"#ffffff");
        
        JXCategoryIndicatorBackgroundView *indicatorView = [[JXCategoryIndicatorBackgroundView alloc] init];
        indicatorView.indicatorColor=FCOLOR(@"#FFFFFF");
//        indicatorView.indicatorCornerRadius=15;
        titleView.indicators = @[indicatorView];

        UIView *view = [UIView new];
        view.frame = FRAME((KSCREEN_W - 210)/2, 5, 210, 30);
        view.backgroundColor = UIColor.clearColor;
        [self.view addSubview:view];
        [view addSubview:titleView];
        view.borderColor=FCOLOR(@"#FFFFFF");
        view.borderWidth=.5;
        view.circle=YES;
        _titleView = titleView;
    }
    return _titleView;
}

- (JXCategoryListContainerView *)containerView{
    if (!_containerView) {
        JXCategoryListContainerView *conView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        conView.backgroundColor = UIColor.clearColor;

        [self.view addSubview:conView];
        _containerView = conView;
    }
    return _containerView;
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

}



@end
