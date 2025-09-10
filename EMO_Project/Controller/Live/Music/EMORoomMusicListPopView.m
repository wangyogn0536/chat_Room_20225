//
//  EMORoomMusicListPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import "EMORoomMusicListPopView.h"
#import "EMOMusicLocalViewController.h"
#import "EMOMusicRemoteViewController.h"

@interface EMORoomMusicListPopView ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;

@property (nonatomic, strong) JXCategoryListContainerView *listContainerView;

/* 内容VC **/
@property (nonatomic, copy) NSArray   * titles;

@property (nonatomic, strong) NSMutableArray   * childsVC;

@property (nonatomic,assign) BOOL isShow;

@end

@implementation EMORoomMusicListPopView


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");
        self.hiddenHeight=487+kSafeBottomSpace;

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
            make.height.mas_equalTo(self.hiddenHeight);
        }];
        self.titles = @[@"音乐馆",@"我的收藏"].mutableCopy;
        self.childsVC=[NSMutableArray array];
        for (int a=0; a<2; a++)
        {
            if (a==1)
            {
                EMOMusicLocalViewController * local =[EMOMusicLocalViewController new];
                local.play_id=self.play_id;
                local.type=a;
                [self.childsVC addObject:local];
            }else
            {
                EMOMusicRemoteViewController * remote =[EMOMusicRemoteViewController new];
                remote.type=a;
                [self.childsVC addObject:remote];
            }
        }

        [self.mainView addSubview:self.titleView];
        [self.mainView addSubview:self.listContainerView];

        self.titleView.listContainer = self.listContainerView;

        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:15];
                
    }
    return self;
}
#pragma mark Delegate
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childsVC[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return 3;
}


// 分页菜单视图
- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , 200, 44)];
        titleView.delegate             = self;
        titleView.titleFont=PFSCRegular(14);
        titleView.titleSelectedFont=PFSCRegular(14);
        titleView.titleColor=FCOLOR(@"#666666");
        titleView.titleSelectedColor=FCOLOR(@"#FFFFFF");
        titleView.titles=self.titles;
        titleView.cellSpacing = 15;
        titleView.backgroundColor = UIColor.clearColor;
        [self.mainView addSubview:titleView];
        
        _titleView = titleView;
    }
    return _titleView;
}


// 列表容器视图
- (JXCategoryListContainerView *)listContainerView {
    if (!_listContainerView) {
        _listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_CollectionView delegate:self];
        _listContainerView.frame = FRAME(0, 44, KSCREEN_W, self.hiddenHeight-44-kSafeBottomSpace);
        _listContainerView.backgroundColor = UIColor.clearColor;
        _listContainerView.scrollView.backgroundColor = UIColor.clearColor;
        _listContainerView.listCellBackgroundColor = UIColor.clearColor;
//        _listContainerView.scrollView.scrollEnabled = NO;
    }
    return _listContainerView;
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
        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}



@end
