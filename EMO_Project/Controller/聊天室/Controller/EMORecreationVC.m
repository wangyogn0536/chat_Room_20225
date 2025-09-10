//
//  EMORecreationVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecreationVC.h"


#import "EMORecreationMainVC.h"
#import "EMORecommendChildVC.h"

#import "EMORecreationChildVC.h"

@interface EMORecreationVC ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * childViews;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * titles;


@end

@implementation EMORecreationVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = UIColor.clearColor;

    self.childViews = @[].mutableCopy;
    self.titles = @[].mutableCopy;

    [self getChannelRequest];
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
            
            [weakSelf.childViews addObject:view];
            [weakSelf.titles addObject:model.name];
            
            for (int i=0; i<weakSelf.dataArr.count; i++) {
                
                EMOHomeChannelModel *model = weakSelf.dataArr[i];
                
                EMORecommendChildVC *view = [[EMORecommendChildVC alloc]init];
                view.model = model;
                [weakSelf.childViews addObject:view];
                
                [weakSelf.titles addObject:model.name];
            }
            weakSelf.titleView.listContainer = weakSelf.containerView;
        }
    }];
}


- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , KSCREEN_W, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#615A5A");
        titleView.titleSelectedColor   = FCOLOR(@"#615A5A");
        titleView.titleFont            = PFSCRegular(16);
        titleView.titleSelectedFont    = PFSCMedium(18);
        titleView.titles = self.titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 20;
        titleView.backgroundColor = KClearColor;
        titleView.averageCellSpacingEnabled = YES;
        titleView.contentScrollViewClickTransitionAnimationEnabled = YES;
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

@end
