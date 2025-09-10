//
//  EMOLiveRoomUserManagerPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOLiveRoomUserManagerPopView.h"

#import "EMOLiveRoomUserManagerChildView.h"

@interface EMOLiveRoomUserManagerPopView ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,EMOBaseViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;

@property (nonatomic, strong) JXCategoryListContainerView *listContainerView;

/* 内容VC **/
@property (nonatomic, copy) NSArray   * childsVC;

@property (nonatomic, strong) EMOUserInfo   * userModel;

@property (nonatomic,assign) BOOL isShow;

@end



@implementation EMOLiveRoomUserManagerPopView

- (instancetype)initWithFrame:(CGRect)frame userModel:(EMOUserInfo *)model
{
    self = [super initWithFrame:frame];
    if (self) {
        self.userModel=model;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");

        self.hiddenHeight=KSCREEN_H*.613;

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
            make.height.mas_equalTo(KSCREEN_H*.613);
        }];
        
        if (model.manager==2)
        {
            NSArray * titleArr =@[@"在线",@"封禁",@"管理员"];
            self.titleView.titles=titleArr;
            NSMutableArray * array =[NSMutableArray array];
            for (int a=0; a<titleArr.count; a++)
            {
                EMOLiveRoomUserManagerChildView * vc =[[EMOLiveRoomUserManagerChildView alloc] initWithType:a];
                vc.model=model;

                [array addObject:vc];
            }
            self.childsVC=array.mutableCopy;

        }else
        {
            NSArray * titleArr =@[@"在线",@"封禁"];
            self.titleView.titles=titleArr;
            NSMutableArray * array =[NSMutableArray array];
            for (int a=0; a<titleArr.count; a++)
            {
                EMOLiveRoomUserManagerChildView * vc =[[EMOLiveRoomUserManagerChildView alloc] initWithType:a];
                vc.model=model;
                [array addObject:vc];
            }
            self.childsVC=array.mutableCopy;
        }
        
        [self EMOAddNotifiCationEvent];

        self.titleView.listContainer = self.listContainerView;

        [self.mainView addSubview:self.listContainerView];

    }
    return self;
}
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventRoomManagerCloseManager){
        [self closeView];
    }
}

#pragma mark Delegate
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childsVC[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return 3;
}

/*
@param categoryView categoryView对象
@param index 选中的index
*/
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index;{

}


#pragma mark lazying

// 分页菜单视图
- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , 200, 44)];
        titleView.delegate             = self;
        titleView.titleFont=PFSCRegular(14);
        titleView.titleSelectedFont=PFSCRegular(14);
        titleView.titleColor=[UIColor colorWithHexString:@"#ffffff" alpha:.6];
        titleView.titleSelectedColor=FCOLOR(@"#ffffff");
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
        _listContainerView.frame = FRAME(0, 44, KSCREEN_W, KSCREEN_H*.613-44);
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
//        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}

@end
