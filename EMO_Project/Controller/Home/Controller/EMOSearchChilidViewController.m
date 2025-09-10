//
//  EMOSearchChilidViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/25.
//

#import "EMOSearchChilidViewController.h"

#import "EMOSearchUserTableViewCell.h"

//#import "EMOSearchRoomTableViewCell.h"
#import "EMODetaultRoomCell.h"

#import "EMOSearchEmptyView.h"

#import "EMOUserDetailController.h"

@interface EMOSearchChilidViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (nonatomic, strong) EMOSearchEmptyView   * emptyView;

@property (nonatomic, strong) UITableView   * tableView;

@property (nonatomic, copy) NSString   * keyStr;


@property (nonatomic, strong) NSMutableArray   * searchArray;

@end

@implementation EMOSearchChilidViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    self.searchArray=[NSMutableArray arrayWithArray:[self getSearchListArray]];
    self.emptyView.tagArray=self.searchArray.mutableCopy;

}

- (void)viewDidLoad
{
    [super viewDidLoad];


    self.view.backgroundColor = UIColor.whiteColor;

    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }

    [self.view addSubview:self.emptyView];
    self.emptyView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

    [self EMOAddNotifiCationEvent];

}
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventRecordToSearch) {

        NSString * searchStr =param[@"searchStr"];
        NSString * selectIndex =param[@"selectIndex"];
        if (selectIndex.integerValue==self.type)
        {
            self.page=1;
            [self searchRequest:searchStr];
            [self updateSearchArrayWith:searchStr];
        }

    }else if (event==EMOActionEventSearchRecordClear)
    {
        [self.searchArray removeAllObjects];

        [self saveSearchListArrayToLocation:self.searchArray];
    }
}

- (void)headerRefreshAction{
    self.page = 1;
    
    [self searchRequest:_keyStr];
}

- (void)footerRefreshAction{
    self.page ++;
    
    [self searchRequest:_keyStr];
}

- (void)searchRequest:(NSString *)keyStr{
    _keyStr = keyStr;
    
    NSMutableDictionary *dict = @{}.mutableCopy;
    [dict setValue:keyStr forKey:@"keywords"];
    [dict setValue:@(self.page) forKey:@"page"];
    [dict setValue:@(self.type) forKey:@"type"];
    WS(weakSelf);
    [EMONetWork emo_get:api_home_search param:dict succ:^(EMOResponse * _Nonnull response) {
        NSArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.type == 1) {
                datas = [EMOUserInfo mj_objectArrayWithKeyValuesArray: response.data[@"list"]];
            }else{
                datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:  response.data[@"list"]];
            }

            if (weakSelf.page == 1) {
                [weakSelf.dataArr removeAllObjects];
            }
            
            
            [weakSelf.dataArr addObjectsFromArray:datas];

        }
        if (datas.count == 0) {
            [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
        }

        if (!CheckArrayNull(weakSelf.dataArr))
        {
            [weakSelf.emptyView setHidden:YES];
        }else
        {
            HUD(@"没有搜索到匹配项");
            [weakSelf.emptyView setHidden:NO];
            weakSelf.emptyView.tagArray=weakSelf.searchArray.mutableCopy;
        }
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView reloadData];
                
    }];
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    if (self.type==1)
    {
        EMOSearchUserTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:EMOSearchUserTableViewCellID forIndexPath:indexPath];
        
        cell.userModel=self.dataArr[indexPath.row];

        [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
        return cell;
    }

    EMODetaultRoomCell *cell = [tableView dequeueReusableCellWithIdentifier:EMODetaultRoomCellID forIndexPath:indexPath];
    
    cell.dataModel=self.dataArr[indexPath.row];

    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;

}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (self.type == 1)
    {
        return 96;
    }
    return 114;
}
- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    if (self.type == 1) {
        
        EMOAccountModel *model = self.dataArr[indexPath.row];
        EMOUserDetailController *vc = EMOUserDetailController.new;
        vc.user_id = model.user_id;
        [self.navigationController pushViewController:vc animated:YES];
        return;
        
    }
    EMOHomeRoomModel *roomModel = self.dataArr[indexPath.row];
    [EMOLiveManager.shared joinRoomAction:IntToString(roomModel.room_id) roomName:roomModel.room_name pwd:@"" creat:NO];
}


#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}

- (UITableView *)tableView{
    if (!_tableView) {
        _tableView = [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.rowHeight = UITableViewAutomaticDimension;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, KSCREEN_W, 0.1)];
        _tableView.tableHeaderView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, KSCREEN_W, 0.1)];

        _tableView.backgroundColor = [UIColor whiteColor];
        [_tableView registerClass:[EMODetaultRoomCell class] forCellReuseIdentifier:EMODetaultRoomCellID];
        [_tableView registerClass:[EMOSearchUserTableViewCell class] forCellReuseIdentifier:EMOSearchUserTableViewCellID];

        _tableView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];
        _tableView.mj_footer = [EMORefreshFooter footerWithRefreshingTarget:self refreshingAction:@selector(footerRefreshAction)];
    }
    return _tableView;
}

- (EMOSearchEmptyView *)emptyView
{
    if (!_emptyView)
    {
        _emptyView=[EMOSearchEmptyView new];
        _emptyView.tag=self.type;
    }
    return _emptyView;
}
-(void)updateSearchArrayWith:(NSString *)searchStr
{
    if ([self.searchArray containsObject:searchStr])
    {
        [self.searchArray removeObject:searchStr];
    }
    [self.searchArray insertObject:searchStr atIndex:0];

    
    if (self.searchArray.count>10)
    {
        [self.searchArray removeLastObject];
    }
    
    [self saveSearchListArrayToLocation:self.searchArray];
}


-(BOOL)saveSearchListArrayToLocation:(NSMutableArray *)listArray
{
    NSArray *array1 =NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask,YES);

    NSString *documents = [array1 lastObject];

    NSString *documentPath = [documents stringByAppendingPathComponent:@"SearchList"];

    NSArray *dataArray= [NSArray arrayWithArray:listArray];
    
    NSData *arrayData = [NSKeyedArchiver archivedDataWithRootObject:dataArray];

    BOOL isTureWrite = [arrayData writeToFile:documentPath atomically:YES];

    return isTureWrite;
  
}
//    取数据反序列化

-(NSArray *)getSearchListArray
{
    NSArray *array1 =NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask,YES);

    NSString *documents = [array1 lastObject];

    NSString *documentPath = [documents stringByAppendingPathComponent:@"SearchList"];

    NSData *resultData = [NSData dataWithContentsOfFile:documentPath];

    NSArray *resultArray = [NSKeyedUnarchiver unarchiveObjectWithData:resultData];//将数据反序列化

    return resultArray;
}
- (NSMutableArray *)searchArray
{
    if (!_searchArray)
    {
        _searchArray=[NSMutableArray array];
    }
    return _searchArray;
}


@end
