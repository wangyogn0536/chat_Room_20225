//
//  EMORanksController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMORanksController.h"
#import "EMORankListChildVC.h"

@interface EMORanksController ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,YBPopupMenuDelegate>
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;
/// 日、周、月
@property (nonatomic, strong) NSArray *titles;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * actions;

@property (weak, nonatomic) IBOutlet UIButton *chooseBtn;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

@property (weak, nonatomic) IBOutlet UIImageView *backView;
@end

@implementation EMORanksController

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0,210, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#FFFFFF");
        titleView.titleSelectedColor   = FCOLOR(@"#FFFFFF");
        titleView.titleFont            = PFSCMedium (15);
        titleView.titleSelectedFont    = PFSCBold(15);
        titleView.titles = self.titles;
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 0;
        titleView.backgroundColor = RGBS(0xffffff, .1);
        titleView.cellWidth = 70;
        titleView.yy_radius = 20;

        // 初始化指示器视图
        JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
        indicatorImageView.indicatorImageView.image = IMAGE(@"EMO_room_img_32");
        indicatorImageView.indicatorImageViewSize = CGSizeMake(70, 40);
        titleView.indicators = @[indicatorImageView];

        UIView *view = [UIView new];
        view.frame = FRAME((KSCREEN_W-210)/2, kNavHeight + 10, 210, 40);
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
        _titles = @[@"日榜",@"周榜",@"月榜"];
    }
    return _titles;
}

#pragma mark -Action
- (IBAction)backAction:(id)sender {
    [self.navigationController popViewControllerAnimated:YES];
}

- (IBAction)chooseAction:(UIButton *)sender {
    
    [YBPopupMenu showRelyOnView:sender titles:@[@"财富榜",@"魅力榜"] icons:nil menuWidth:80 otherSettings:^(YBPopupMenu *popupMenu) {
        popupMenu.delegate = self;
        popupMenu.font = PFSCMedium(14);
        popupMenu.textColor = FCOLOR(@"#141414");
        popupMenu.maxVisibleCount = 20;
    }];

}

#pragma mark - <YBPopupMenuDelegate>
- (void)ybPopupMenu:(YBPopupMenu *)ybPopupMenu didSelectedAtIndex:(NSInteger)index {
    NSString *titleStr = ybPopupMenu.titles[index];
    
    NSInteger indexCount = 0;
    
    if ([titleStr isEqualToString:@"魅力榜"]) {
        
        self.backView.image = IMAGE(@"emo_rank_charm_bg");
        
        [self.chooseBtn setTitle:@"魅力" forState:0];
        
        indexCount = 1;

    }else if ([titleStr isEqualToString:@"财富榜"]){
        
        self.backView.image = IMAGE(@"emo_rank_wealth_bg");

        [self.chooseBtn setTitle:@"财富" forState:0];

        indexCount = 0;
    }
    
    EMORankListChildVC *vc = self.dataArr[self.selectIndex];

    for (EMORankListChildVC *vc in self.dataArr) {
        vc.index = indexCount;
    }
    
    [vc requestRankList];
}


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.backView.contentMode = UIViewContentModeScaleAspectFill;
    self.backView.image = IMAGE(@"emo_rank_wealth_bg");

    [self.backView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.mas_equalTo(0);
        make.height.mas_equalTo(319);
    }];
    
    for (NSInteger i = 0; i < self.titles.count; i++) {
        EMORankListChildVC *vc = EMORankListChildVC.new;
        vc.index = 0;
        vc.type = i;
        [self.dataArr addObject:vc];
    }

    self.titleView.listContainer = self.containerView;

    [self.containerView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(kNavHeight + 58);
    }];

    [self.chooseBtn layoutButtonWithEdgeInsetsStyle:MKButtonEdgeInsetsStyleRight imageTitleSpace:6];
    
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
