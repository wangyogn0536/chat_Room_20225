//
//  EMONoblesController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMONoblesController.h"
#import "EMONobleChildController.h"

@interface EMONoblesController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

@property (nonatomic, assign) NSInteger    selectIndex;

/* titles **/
@property (nonatomic, copy) NSMutableArray   * titles;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * controllers;

@end

@implementation EMONoblesController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    _titles = @[].mutableCopy;
    _controllers = @[].mutableCopy;
    
    [self getNobleListRequest];
    
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    
    //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
    
}

- (void)getNobleListRequest{
    WS(weakSelf);

    [EMONetWork emo_get:api_noble_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            NSMutableArray *datas = [EMONobleModel mj_objectArrayWithKeyValuesArray:response.data[@"noble_list"]];
            
            for (EMONobleModel *model in datas) {
                if (model.status) {
                    [weakSelf.dataArr addObject:model];
                }
            }
            
            [weakSelf creatListContainer];
        }
    }];
    
}

- (void)creatListContainer{
        
    for (NSInteger i=0; i<self.dataArr.count; i++) {
        EMONobleModel *model = self.dataArr[i];
        
        EMONobleChildController *vc = EMONobleChildController.new;
        vc.model = model;
        [self.controllers addObject:vc];
        
        [_titles addObject:model.name];
    }
    
    self.titleView.listContainer = self.containerView;
    
    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(kNavHeight+30);
    }];
    
}


- (IBAction)nobleBackAction:(UIButton *)sender {
    
    [self.navigationController popViewControllerAnimated:YES];
    
}
- (IBAction)rightAction:(UIButton *)sender {
    
//    [EMOAPPTool toWebController:@"贵族说明" url:EMO_guizu navi:YES];
    
}

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(15,kNavHeight , KSCREEN_W-30, 30)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#999999");
        titleView.titleSelectedColor   = FCOLOR(@"#FFFFFF");
        titleView.titleFont            = PFSCRegular (15);
        titleView.titleSelectedFont    = PFSCRegular(15);
        titleView.titles = _titles;
        titleView.cellSpacing = 0;
        titleView.cellWidth = 45;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 0;
        titleView.backgroundColor = UIColor.clearColor;
        
        JXCategoryIndicatorLineView *lineView = [[JXCategoryIndicatorLineView alloc] init];
        lineView.indicatorColor               = FCOLOR(@"#F0D39E");
        lineView.indicatorWidth               = 20;
        lineView.indicatorHeight              = 4;
        titleView.indicators                  = @[lineView];
        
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

//返回列表的数量
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return self.dataArr.count;
}
//根据下标index返回对应遵从`JXCategoryListContentViewDelegate`协议的列表实例
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.controllers[index];
}



@end

