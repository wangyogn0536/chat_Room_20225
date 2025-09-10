//
//  EMORecommendVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecommendVC.h"

#import "EMORecommendChildVC.h"

@interface EMORecommendVC ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,SDCycleScrollViewDelegate>
@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * childViews;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * titles;


@end

@implementation EMORecommendVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    
    [self.view addSubview:self.cycleScrollView];
    self.cycleScrollView.sd_layout
    .leftSpaceToView(self.view, 15)
    .rightSpaceToView(self.view, 15)
    .topSpaceToView(self.view,0)
    .heightIs(CGFLOAT_MIN);
    self.cycleScrollView.cornerRadius=15;
    self.titles = @[@"推荐",@"房主是女生",@"房主是男生"].mutableCopy;
    self.childViews = @[].mutableCopy;

    for (int a=0; a<self.titles.count; a++)
    {
        EMORecommendChildVC * vc =EMORecommendChildVC.new;
        vc.type=a;
        [self.childViews addObject:vc];
    }
    self.titleView.listContainer = self.containerView;
    
    [self requestHomeBanner];
}
- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"3"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
         
            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            if (banners.count>0)
            {
                weakSelf.cycleScrollView.sd_resetLayout
                .leftSpaceToView(weakSelf.view, 15)
                .rightSpaceToView(weakSelf.view, 15)
                .topSpaceToView(weakSelf.view,20)
                .heightIs(70);

                NSMutableArray *images = @[].mutableCopy;
                for (EMOBannerModel * model in banners) {
                    [images addObject:model.cover_url];
                }
                weakSelf.cycleScrollView.imageURLStringsGroup = images;

                [weakSelf.titleView setFrame:CGRectMake(0, 110, KSCREEN_W, 40)];
                [weakSelf.containerView setFrame:FRAME(0, 150, KSCREEN_W, KSCREEN_H-kNavHeight-kTabBarHeight-150)];
            }
        }
    }];
    
}
 
#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}


//返回列表的数量
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return self.childViews.count;
}
//根据下标index返回对应遵从`JXCategoryListContentViewDelegate`协议的列表实例
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childViews[index];
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    
    EMOBannerModel *model = self.dataArr[index];
    NSDictionary *dict = @{
        @"index":@(index),
        @"model":model
    };
    
//    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomBannerAction, dict);

}


#pragma mark -- LazyLoad
- (SDCycleScrollView *)cycleScrollView {
    if (!_cycleScrollView) {
        _cycleScrollView = [[SDCycleScrollView alloc] init];
        _cycleScrollView.delegate = self;
        _cycleScrollView.backgroundColor = UIColor.clearColor;
        _cycleScrollView.pageControlStyle = SDCycleScrollViewPageContolStyleClassic;
        _cycleScrollView.autoScroll = YES;
        _cycleScrollView.infiniteLoop = YES;
        _cycleScrollView.showPageControl = YES;
        _cycleScrollView.hidesForSinglePage = NO;
        _cycleScrollView.autoScrollTimeInterval = 3;
        _cycleScrollView.pageControlBottomOffset = -25;
        _cycleScrollView.currentPageDotColor = UIColor.whiteColor;
        _cycleScrollView.pageDotColor = [FCOLOR(@"#ffffff") colorWithAlphaComponent:0.5];
        _cycleScrollView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill;
    }
    return _cycleScrollView;
}

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , KSCREEN_W, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#666666");
        titleView.titleSelectedColor   = FCOLOR(@"#916BFE");
        titleView.titleFont            = PFSCMedium (14);
        titleView.titleSelectedFont    = PFSCBold(16);
        titleView.titles = self.titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 20;
        titleView.backgroundColor = UIColor.clearColor;
        titleView.averageCellSpacingEnabled = NO;
        titleView.contentScrollViewClickTransitionAnimationEnabled = NO;
        [self.view addSubview:titleView];
        _titleView = titleView;
    }
    return _titleView;
}

- (JXCategoryListContainerView *)containerView{
    if (!_containerView) {
        JXCategoryListContainerView *conView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        conView.frame = FRAME(0, 40, KSCREEN_W, KSCREEN_H-kNavHeight-kTabBarHeight-40);
        [self.view addSubview:conView];
        _containerView = conView;
    }
    return _containerView;
}


@end
