//
//  EMOLiveRoomRightEditView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOLiveRoomRightEditView.h"

#import "EMOLiveRoomRightEditHeadVIew.h"

#import "EMOLiveRoomRightRecommentCell.h"

@interface EMOLiveRoomRightEditView ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (nonatomic,assign) BOOL isShow;

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)EMOLiveRoomRightEditHeadVIew * headView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMOLiveRoomRightEditView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.mainView = [[UIView alloc] init];
        [self addSubview:self.mainView];
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");
        self.hiddenHeight=KSCREEN_W*.667;
//        self.mainView.sd_layout
//        .topSpaceToView(self, 0)
//        .rightSpaceToView(self, -self.hiddenHeight)
//        .bottomSpaceToView(self, 0)
//        .widthIs(self.hiddenHeight);
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.equalTo(self);
            make.right.equalTo(self.mas_right).offset(self.hiddenHeight);
            make.width.mas_equalTo(self.hiddenHeight);
        }];
        
        
        
        self.headView =[[EMOLiveRoomRightEditHeadVIew alloc]initWithFrame:CGRectMake(0, kStatusBarHeight, self.hiddenHeight, 75)];

        WS(weakSelf);
        self.headView.actionTapBlock = ^(NSString * _Nonnull titleStr) {

            if ([titleStr isEqualToString:@"收起房间"])
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomPackUp, @{});
            }else if ([titleStr isEqualToString:@"退出房间"])
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
            }else if ([titleStr isEqualToString:@"分享房间"])
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomShare, @{});
            }else if ([titleStr isEqualToString:@"举报房间"])
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomReport, @{});
            }
            [weakSelf closeView];
        };
        [self.mainView addSubview:self.headView];

        [self.mainView addSubview:self.tableView];

        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(self.headView.mas_bottom);
            make.bottom.mas_equalTo(0);
        }];

        [self layoutIfNeeded];
//        [self.mainView cornerRadius:EMOCornerRadiusTop radius:13];
        [self requestRoomList];
    }
    return self;
}
- (void)requestRoomList{
    
    NSDictionary *dict = @{@"page":@(1)};
    WS(weakSelf);
    [EMONetWork emo_get:api_hot_room param:dict succ:^(EMOResponse * _Nonnull response) {
        NSArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            weakSelf.listArray=[NSMutableArray arrayWithArray:datas];
            
        }
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView reloadData];

    }];
    
}

#pragma mark  TableVeiwDatasource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.listArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return  [tableView cellHeightForIndexPath:indexPath model:self.listArray[indexPath.row] keyPath:@"dataModel" cellClass:[EMOLiveRoomRightRecommentCell class] contentViewWidth:KSCREEN_W*.667];
}
-(UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section
{
    UIView *footView =[UIView new];
    
    return footView;
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section
{
    return 0;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 50;
}
-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    UIView *headView =[UIView new];
    
    UILabel * topLab =[UILabel labelWithText:@"热门推荐" font:PFSCMedium(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    [headView addSubview:topLab];
    topLab.sd_resetLayout
    .leftSpaceToView(headView, 10)
    .topSpaceToView(headView, 20)
    .rightSpaceToView(headView, 15)
    .heightIs(20);
    return headView;

}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOLiveRoomRightRecommentCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOLiveRoomRightRecommentCellID forIndexPath:indexPath];

    if (!CheckArrayNull(self.listArray))
    {
        cell.dataModel=self.listArray[indexPath.row];
    }
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOHomeRoomModel *model=self.listArray[indexPath.item];
    
    if (EMOLiveManager.shared.roomIdStr.length >0)
    {
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:IntToString(model.room_id)]) { // 同一间房间
            return;
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
            }];
        }
    }else
    {
        [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
    }
}


#pragma mark - lazy
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _tableView.delegate=self;
        _tableView.dataSource=self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.backgroundColor = [UIColor whiteColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.pagingEnabled=NO;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(10, 0, KSCREEN_W, 0.1)];
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOLiveRoomRightRecommentCell class] forCellReuseIdentifier:EMOLiveRoomRightRecommentCellID];
        }
    return _tableView;
}
- (NSMutableArray *)listArray
{
    if (!_listArray)
    {
        _listArray=[NSMutableArray array];
    }
    return _listArray;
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
            make.right.equalTo(self.mas_right).offset(self.hiddenHeight);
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
            make.right.equalTo(self.mas_right).offset(0);
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}


@end
