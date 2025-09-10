//
//  EMOLiveRoomUserBankPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/29.
//

#import "EMOLiveRoomUserBankPopView.h"

#import "EMOLiveRoomUserRankChildVC.h"

#import "EMOLiveUserListChildView.h"

@interface EMOLiveRoomUserBankPopView ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;
/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

@property (nonatomic, strong) NSMutableArray   * dataArr;

@property (nonatomic,assign) BOOL isShow;

@end

@implementation EMOLiveRoomUserBankPopView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        [self addSubview:self.mainView];
        self.mainView.backgroundColor = FCOLOR(@"#242237");

        self.hiddenHeight=KSCREEN_H*.733;
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
            make.height.mas_equalTo(self.hiddenHeight);
        }];

        self.mainView.cornerDirection=CornerDirectionLeftTop|CornerDirectionRightTop;
        self.mainView.cornerRadius=10;
        
        UIImageView * bkImgV =[UIImageView new];
        bkImgV.contentMode=UIViewContentModeScaleAspectFill;
        bkImgV.clipsToBounds=YES;
        bkImgV.image=IMAGE(@"room_rank_bg");
        [self.mainView addSubview:bkImgV];
        bkImgV.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        
        self.dataArr = @[].mutableCopy;
        
        for (NSInteger i=0; i<2; i++) {
            EMOLiveRoomUserRankChildVC *vc = EMOLiveRoomUserRankChildVC.new;
            vc.index = i;
            [self.dataArr addObject:vc];
//            EMOLiveManager.shared.roomIdStr
        }
        EMOLiveUserListChildView *vc = EMOLiveUserListChildView.new;
        WS(weakSelf);
        vc.checkuserCallBack = ^{
            [weakSelf closeView];
        };
        [self.dataArr addObject:vc];

        self.titleView.listContainer = self.containerView;
        self.containerView.sd_layout
        .leftEqualToView(self.mainView)
        .rightEqualToView(self.mainView)
        .topSpaceToView(self.mainView, 65)
        .bottomSpaceToView(self.mainView,0);

    }
    
    return self;
}


- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , 330, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = [UIColor colorWithHexString:@"#FFFFFF" alpha:.6];
        titleView.titleSelectedColor   = FCOLOR(@"#FFFFFF");
        titleView.titleFont            = PFSCRegular (16);
        titleView.titleSelectedFont    = PFSCRegular(19);
        titleView.titles = @[@"贡献榜",@"魅力榜",@"在线列表"];
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellSpacing = 0;
        titleView.backgroundColor = UIColor.clearColor;
        titleView.cellWidth = 100;
        titleView.titleLabelVerticalOffset=-3;
        
        // 初始化指示器视图
        JXCategoryIndicatorLineView *indicatorView = [[JXCategoryIndicatorLineView alloc] init];
        indicatorView.indicatorColor=FCOLOR(@"#FFFFFF");
        indicatorView.indicatorWidth = 18;
        indicatorView.indicatorHeight = 7;
        indicatorView.indicatorCornerRadius=3.5;
        indicatorView.componentPosition=JXCategoryComponentPosition_Bottom;
        titleView.indicators = @[indicatorView];
        
        UIView *view = [UIView new];
        view.frame = FRAME((KSCREEN_W - 330)/2, 15, 330, 40);
        view.backgroundColor = UIColor.clearColor;
        [self.mainView addSubview:view];
        [view addSubview:titleView];
        
        _titleView = titleView;
    }
    return _titleView;
}

- (JXCategoryListContainerView *)containerView{
    if (!_containerView) {
        JXCategoryListContainerView *conView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        conView.backgroundColor=KClearColor;
        [self.mainView addSubview:conView];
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

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{

    for (UITouch * touch in touches) {

        if (touch.view != self) {
            return;
        }
    }


    [self closeView];
}

- (void)closeView
{
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset((self.mainView.getHeight - self.hiddenHeight));
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) {
        self.hidden = YES;
        self.isShow = NO;
    }];
}

- (void)startAnimation
{
    self.hidden = NO;
    self.isShow = YES;
    
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset(0);
        }];
//        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}

@end
