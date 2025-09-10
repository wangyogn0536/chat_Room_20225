//
//  EMOSearchEmptyView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/24.
//

#import "EMOSearchEmptyView.h"

#import "EMONormalCell.h"
#import "EMOSearchHeadView.h"
#import "EMODetaultRoomCell.h"


@interface EMOSearchEmptyView ()<UITableViewDelegate,UITableViewDataSource>

@property(nonatomic ,strong)UITableView * tableView;
@property(nonatomic ,strong)EMOSearchHeadView * headView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMOSearchEmptyView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.clipsToBounds=YES;

        self.page=1;
        self.backgroundColor = UIColor.whiteColor;
        [self addSubview:self.tableView];
        self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

        self.headView=[[EMOSearchHeadView alloc] initWithFrame:CGRectMake(0, 0, KSCREEN_W, 0)];
        self.headView.tag=self.tag;
        
        [self.tableView setTableHeaderView:self.headView];

        WS(weakSelf);
        self.headView.updateBlock = ^(CGFloat height) {
            [weakSelf.headView setFrame:CGRectMake(0, 0, KSCREEN_W, height)];

            [weakSelf.tableView setTableHeaderView:weakSelf.headView];
        };

        [self requestRoomList];
    }
    return self;
}

- (void)setTagArray:(NSArray *)tagArray
{
    _tagArray=tagArray;
    self.headView.tagArray=tagArray;
}

- (void)requestRoomList{
    
    NSDictionary *dict = @{@"page":@(self.page)};
    WS(weakSelf);
    [EMONetWork emo_get:api_hot_room param:dict succ:^(EMOResponse * _Nonnull response) {
        NSArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            [weakSelf.listArray addObjectsFromArray:datas];

            
        }
        if (datas.count == 0) {
            [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
        }

        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView reloadData];

    }];
    
}
-(NSArray *)getSearchListArray
{
    NSArray *array1 =NSSearchPathForDirectoriesInDomains(NSDocumentDirectory,NSUserDomainMask,YES);

    NSString *documents = [array1 lastObject];

    NSString *documentPath = [documents stringByAppendingPathComponent:@"SearchList"];

    NSData *resultData = [NSData dataWithContentsOfFile:documentPath];

    NSArray *resultArray = [NSKeyedUnarchiver unarchiveObjectWithData:resultData];//将数据反序列化

    return resultArray;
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
-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    UIView *headView =[UIView new];
    headView.backgroundColor=WhiteColor;
    UILabel *lab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    lab.text=@"推荐房间";
    [headView addSubview:lab];
    lab.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 15, 0, 0));
    return headView;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 40;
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
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOHomeRoomModel *roomModel = self.listArray[indexPath.row];
    [EMOLiveManager.shared joinRoomAction:IntToString(roomModel.room_id) roomName:roomModel.room_name pwd:@"" creat:NO];
}


#pragma mark - lazy
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate=self;
        _tableView.dataSource=self;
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
