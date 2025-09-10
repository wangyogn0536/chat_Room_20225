//
//  EMOLiveUserListChildView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOLiveUserListChildView.h"

#import "EMOLiveRoomUserManagerCell.h"

@interface EMOLiveUserListChildView ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,UITextFieldDelegate>
@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@end
@implementation EMOLiveUserListChildView

- (UIView *)listView {
    return self.view;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;

    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));


    self.page=1;
    [self requestUserListData:@""];
}

//EMO_NOTIFICATION_OBJ(EMOLiveRoomUserManagerChildView.class, EMOActionEventRoomManagerUserUpdate, @{});

-(void)requestUserListData:(NSString *)sarchStr
{
    NSMutableDictionary *dict = @{@"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr)}.mutableCopy;
    [dict setValue:@(self.page) forKey:@"page"];
    [dict setValue:@"" forKey:@"keywords"];

    NSString *apiStr= api_room_user_list;
    
    WS(weakSelf);
    [EMONetWork emo_get:apiStr param:dict succ:^(EMOResponse * _Nonnull response) {

        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSArray *datas;
            
            datas = [EMOUserInfo mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            
            if (datas.count == 0) {
                [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
            }
            [weakSelf.listArray addObjectsFromArray:datas];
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
    return 57;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    return 50;
}
-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    UIView *headView =[UIView new];
    headView.backgroundColor=KClearColor;
    
    return headView;

}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOLiveRoomUserManagerCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOLiveRoomUserManagerCellID forIndexPath:indexPath];
    cell.sd_indexPath=indexPath;
    cell.dataModel=self.listArray[indexPath.row];
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    EMOUserInfo * userM=self.listArray[indexPath.row];
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomLookUserDetail, @{@"userId":@(userM.user_id)});
    if (self.checkuserCallBack)
    {
        self.checkuserCallBack();
    }
}
#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return KClearColor;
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
        NSForegroundColorAttributeName:[UIColor whiteColor],
        NSParagraphStyleAttributeName:paragraph
    };
    
    return [[NSAttributedString alloc] initWithString:text attributes:attributes];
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
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(10, 0, KSCREEN_W, 0.1)];
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOLiveRoomUserManagerCell class] forCellReuseIdentifier:EMOLiveRoomUserManagerCellID];
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestUserListData:@""];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf requestUserListData:@""];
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

-(void)dealloc
{
    [NOTIFICATIONCENTER removeObserver:self];
}

@end
