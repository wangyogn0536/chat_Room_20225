//
//  EMORecreationMainVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecreationMainVC.h"

#import "EMOPartyListModel.h"

#import "EMONewTJCell.h"

#import "EMONormalCell.h"

#import "EMORecreationHeadView.h"

#import "EMORecreationBannerHeadView.h"

#import "EMOYujianCardModel.h"


@interface EMORecreationMainVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)EMORecreationHeadView * headView;
@property(nonatomic ,strong)EMORecreationBannerHeadView * bannerView;

@property(nonatomic ,strong)NSMutableArray * bannerArray;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property(nonatomic ,strong)NSMutableArray * topArray;

@end

@implementation EMORecreationMainVC

- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor=KClearColor;
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }

    self.bannerArray=@[].mutableCopy;
//    self.headView =[[EMORecreationHeadView alloc]initWithFrame:CGRectMake(0, 0, KSCREEN_W, 0)];
//    WS(weakSelf);
//    self.headView.refreshViewBlock = ^(CGFloat viewHeight) {
//        [weakSelf.headView setFrame:CGRectMake(0, 0, KSCREEN_W, viewHeight)];
//        [weakSelf.tableView setTableHeaderView:weakSelf.headView];
//    };
//    [self.tableView setTableHeaderView:self.headView];

//    [self requestRandowHeadLabel];
//    [self requestHomeBanner];
    
//    [self requestXTRoomList];
    [self requestRoomList];
}

- (void)requestRandowHeadLabel{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_room_random_label param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data))
        {
            NSMutableArray *datas = [EMOGameModel mj_objectArrayWithKeyValuesArray:response.data];
            
            weakSelf.headView.listArr=datas.mutableCopy;
        }else
        {
            weakSelf.headView.listArr=[NSArray array];
        }
    }];
}
- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"3"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
         
            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.bannerArray = [NSMutableArray arrayWithArray:banners];
            [weakSelf.tableView reloadData];
        }
    }];
    
}
- (void)requestXTRoomList{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_room_new_room param:@{} succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.topArray=[NSMutableArray arrayWithArray:datas];
        }
        [weakSelf.tableView reloadData];
    }];
}

- (void)requestRoomList{
    
    NSDictionary *dict = @{@"page":@(self.page)};
    WS(weakSelf);
    [EMONetWork emo_get:api_hot_room param:dict succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            [weakSelf.listArray addObjectsFromArray:datas];

            if (datas.count == 0) {
                [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
            }
            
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
//    if (indexPath.row==0)
//    {
//        return  [tableView cellHeightForIndexPath:indexPath model:self.topArray keyPath:@"dataArray" cellClass:[EMONewTJCell class] contentViewWidth:KSCREEN_W];
//    }else
//    {
    if (!CheckArrayNull(self.listArray))
    {
        EMOPartyListModel * model =self.listArray[indexPath.row];

        return  [tableView cellHeightForIndexPath:indexPath model:model keyPath:@"dataModel" cellClass:[EMONormalCell class] contentViewWidth:KSCREEN_W];

    }
//    }
    return CGFLOAT_MIN;
}

-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
//    if (!CheckArrayNull(self.bannerArray))
//    {
//        return 90;
//    }
    return CGFLOAT_MIN;
}
-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    UIView *headView =[UIView new];
    
//    self.bannerView=[EMORecreationBannerHeadView new];
//    self.bannerView.bannerArr=self.bannerArray;
//
//    [headView addSubview:self.bannerView];
//    self.bannerView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);
    return headView;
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
//    if (indexPath.row==0)
//    {
//        EMONewTJCell * cell =[tableView dequeueReusableCellWithIdentifier:EMONewTJCellID forIndexPath:indexPath];
//        cell.dataArray=self.topArray;
//
//        [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
//        return cell;
//    }

    EMONormalCell * cell =[tableView dequeueReusableCellWithIdentifier:EMONormalCellID forIndexPath:indexPath];
    if (!CheckArrayNull(self.listArray))
    {
        EMOPartyListModel * model =self.listArray[indexPath.row];
        cell.dataModel=model;
    }
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;

}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
//    if (indexPath.row>0)
//    {
        EMOHomeRoomModel *model=self.listArray[indexPath.row-1];
        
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
//    }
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
        [_tableView registerClass:[EMONewTJCell class] forCellReuseIdentifier:EMONewTJCellID];
        [_tableView registerClass:[EMONormalCell class] forCellReuseIdentifier:EMONormalCellID];
        
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
//            [weakSelf requestRandowHeadLabel];
//            [weakSelf requestHomeBanner];
//            [weakSelf requestXTRoomList];
            [weakSelf requestRoomList];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
//            [weakSelf requestXTRoomList];
            [weakSelf requestRoomList];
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
