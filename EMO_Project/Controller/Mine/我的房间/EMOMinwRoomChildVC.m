//
//  EMOMinwRoomChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOMinwRoomChildVC.h"

#import "EMODetaultRoomCell.h"
#import "EMOYujianCardModel.h"
#import "EMOPartyListModel.h"


@interface EMOMinwRoomChildVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property (nonatomic, assign) BOOL    isShow;

@end

@implementation EMOMinwRoomChildVC

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}

- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.page=1;

    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    if (self.vcType==0)
    {
        UILongPressGestureRecognizer *longpress = [[UILongPressGestureRecognizer alloc]initWithTarget:self action:@selector(pressAction:)];
        longpress.minimumPressDuration=.75;
        [self.tableView addGestureRecognizer:longpress];
    }

    [self requestRoomInfo];

}

-(void)requestRoomInfo
{
    NSString * apiStr;
    if (self.vcType==0)
    {
        apiStr=api_user_my_collect_room;
    }else if (self.vcType==1)
    {
        apiStr=api_user_my_room;
    }else if (self.vcType==2)
    {
        apiStr=api_user_my_manager_room;
    }else
    {
        apiStr =api_user_my_visit_room;
    }
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_get:apiStr param:@{@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        NSArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data)){
            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            datas= [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        if (datas.count == 0) {
            [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
        }

        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView reloadData];
        [[EMOHUDManager shareInstance] hide];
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
    return  [tableView cellHeightForIndexPath:indexPath model:self.listArray[indexPath.row] keyPath:@"dataModel" cellClass:[EMODetaultRoomCell class] contentViewWidth:KSCREEN_W];
}
-(UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section
{
    UIView *footView =[UIView new];
    
    return footView;
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section
{
    return 10;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMODetaultRoomCell * cell =[tableView dequeueReusableCellWithIdentifier:EMODetaultRoomCellID forIndexPath:indexPath];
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
            [[EMOLiveManager shared] bubblesAction];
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

- (void)pressAction:(UILongPressGestureRecognizer *)longPressGesture
{
    NSIndexPath *currentIndexPath=nil;
    if (longPressGesture.state == UIGestureRecognizerStateBegan) {//手势开始
        CGPoint point = [longPressGesture locationInView:self.tableView];
        currentIndexPath = [self.tableView indexPathForRowAtPoint:point];
    }
    
    if (longPressGesture.minimumPressDuration >= .75)//手势结束
    {
        if (self.isShow)
        {
            return;
        }
        if (CheckArrayNull(self.listArray)) {
            return;
        }

        if (!currentIndexPath) {
            return;
        }
        WS(weakSelf);
        EMOHomeRoomModel *model =self.listArray[currentIndexPath.row];
        NSArray * titles=@[@"取消收藏"];

        EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:titles cancelTitle:@"取消" selectedBlock:^(NSString *title) {
            weakSelf.isShow=NO;
            [weakSelf collectRoomAction:model.room_id];
        } cancelBlock:^{
            weakSelf.isShow=NO;

        }];
        optionsView.backgroundColor=FCOLOR(@"#242237");
        optionsView.color=FCOLOR(@"#ffffff");
        self.isShow=YES;
        [RootVC.view addSubview:optionsView];
    }
}

- (void)collectRoomAction:(NSInteger)roomId{
    WS(weakSelf);
    [EMONetWork emo_post:api_cancel_room_collect param:@{@"room_id":@(roomId)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            HUD(@"已取消收藏该房间");
            [weakSelf.tableView.mj_header beginRefreshing];
        }
    }];
}

#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return FCOLOR(@"#FFFFFF");
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView
{
    return IMAGE(@"EMO_empty_img");
}
- (NSAttributedString *)descriptionForEmptyDataSet:(UIScrollView *)scrollView {
    NSString *text = @"空空如也";
    
    NSMutableParagraphStyle *paragraph = [NSMutableParagraphStyle new];
    paragraph.lineBreakMode = NSLineBreakByWordWrapping;
    paragraph.alignment = NSTextAlignmentCenter;
    
    NSDictionary *attributes = @{
        NSFontAttributeName:[UIFont systemFontOfSize:14.0f],
        NSForegroundColorAttributeName:[UIColor lightGrayColor],
        NSParagraphStyleAttributeName:paragraph
    };
    
    return [[NSAttributedString alloc] initWithString:text attributes:attributes];
}

#pragma mark - lazy
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate=self;
        _tableView.dataSource=self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMODetaultRoomCell class] forCellReuseIdentifier:EMODetaultRoomCellID];
        
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestRoomInfo];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
            [weakSelf requestRoomInfo];
        }];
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
@end
