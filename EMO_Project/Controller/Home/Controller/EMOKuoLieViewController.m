//
//  EMOKuoLieViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOKuoLieViewController.h"

#import "EMOKuoLieGameCell.h"
#import "EMOKuoLieARoomCell.h"
#import "EMOKuoLieHeadView.h"

#import "EMOCreatRoomView.h"

#import "EMOCreatRoomFloatingView.h"


@interface EMOKuoLieViewController ()<UITableViewDelegate,UITableViewDataSource>

@property(nonatomic ,strong)NSString * sortTitleStr;

@property(nonatomic ,strong)UITableView * tableView;


@property(nonatomic ,strong)NSMutableArray * listArray;

@property(nonatomic ,strong)NSMutableArray * gameArray;

@property(nonatomic ,strong)NSString * chooseChannleId;

@end

@implementation EMOKuoLieViewController

- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    [self getUserBindCheck];
//    [self requestTopGameCategary];
    [self requestKuoLieRoomList];

}

#pragma makr network

-(void)requestTopGameCategary
{
    WS(weakSelf);
    [EMONetWork emo_get:api_room_game_category param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data))
        {
            NSMutableArray *datas = [EMOGameModel mj_objectArrayWithKeyValuesArray:response.data];
            
            weakSelf.gameArray=[NSMutableArray arrayWithArray:datas];
        }
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView reloadData];

    }];
}

-(void)requestKuoLieRoomList
{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_get:api_room_expansion_room param:@{@"page":@(self.page),@"channel_id":KIFISNULL(self.chooseChannleId),@"game_id":@""} succ:^(EMOResponse * _Nonnull response) {
        NSMutableArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }

            datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        if (datas.count == 0) {
            [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
        }

        if (CheckArrayNull(weakSelf.listArray)) {
            [weakSelf showEmpty:@"空空如也"];
        }else{
            [weakSelf hiddenEmpty];
        }

        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView reloadData];
        [[EMOHUDManager shareInstance] hide];

    }];
}


- (void)getUserBindCheck{
    
    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
                
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            EMOUserBindModel *bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];

            if (bindModel.is_real_name == 1) {
                USER.info.is_real_name=1;
            }
        }
    }];
}

#pragma mark  TableVeiwDatasource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if (section==1)
    {
        return self.listArray.count;
    }
    return 1;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section==0)
    {
        if (!CheckArrayNull(self.gameArray))
        {
            if (self.gameArray.count==1)
            {
                return 123;
            }
            return 220;
        }
    }else if (indexPath.section==1)
    {
        return  [tableView cellHeightForIndexPath:indexPath model:self.listArray[indexPath.row] keyPath:@"dataModel" cellClass:[EMOKuoLieARoomCell class] contentViewWidth:KSCREEN_W];
    }
    return CGFLOAT_MIN;

}
-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    UIView *headView =[UIView new];
    if (section==1)
    {
        EMOKuoLieHeadView *sortView =[EMOKuoLieHeadView new];
        if (!KStringIsNull(self.sortTitleStr)) {
            sortView.titleStr=self.sortTitleStr;
        }
        [headView addSubview:sortView];
        sortView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));
        WS(weakSelf);
        sortView.chooseBlock = ^(NSInteger index) {
            if (index==0)
            {
                EMOCreatRoomView *filterView = [[EMOCreatRoomView alloc]initWithFrame:RootVC.view.bounds isChooseModel:YES];
                [RootVC.view addSubview:filterView];
                [filterView startAnimation];

                filterView.chooseBlock = ^(NSString * _Nonnull chooseChannleId, NSString * _Nonnull chooseChannleName) {
                    weakSelf.page=1;
                    weakSelf.sortTitleStr=chooseChannleName;
                    weakSelf.chooseChannleId=chooseChannleId;
                    [weakSelf requestKuoLieRoomList];

                };
                return;
            }
            if (EMOLiveManager.shared.roomIdStr.length >0)
            {
                [[EMOLiveManager shared] bubblesAction];
            }else
            {
                EMOCreatRoomView *creatRoomView = [[EMOCreatRoomView alloc]initWithFrame:RootVC.view.bounds isChooseModel:NO];
                [RootVC.view addSubview:creatRoomView];
                [creatRoomView startAnimation];
            }
        };
    }
    
    return headView;

}
-(UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section
{
    UIView *footView =[UIView new];
    
    return footView;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    if (section==1)
    {
        return 45;
    }
    return CGFLOAT_MIN;
}

-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section
{
    return CGFLOAT_MIN;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section==0)
    {
        
        EMOKuoLieGameCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOKuoLieGameCellID forIndexPath:indexPath];
        cell.gameArray=self.gameArray;

        [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
        return cell;
        
    }
    EMOKuoLieARoomCell *cell = [tableView dequeueReusableCellWithIdentifier:EMOKuoLieARoomCellID forIndexPath:indexPath];
    cell.sd_indexPath=indexPath;
    if (!CheckArrayNull(self.listArray))
    {
        cell.dataModel=self.listArray[indexPath.row];
    }
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;

}

-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section==1)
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
}


#pragma mark - lazy
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _tableView.delegate=self;
        _tableView.dataSource=self;
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.backgroundColor = [UIColor whiteColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(10, 0, KSCREEN_W, 0.1)];
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOKuoLieGameCell class] forCellReuseIdentifier:EMOKuoLieGameCellID];
        [_tableView registerClass:[EMOKuoLieARoomCell class] forCellReuseIdentifier:EMOKuoLieARoomCellID];
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
//            [weakSelf requestTopGameCategary];
            [weakSelf requestKuoLieRoomList];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
            [weakSelf requestKuoLieRoomList];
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
