//
//  EMORecreationChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecreationChildVC.h"

#import "EMONormalCell.h"
#import "EMOYujianCardModel.h"
#import "EMOPartyListModel.h"

#import "EMORecreationBannerHeadView.h"

@interface EMORecreationChildVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)EMORecreationBannerHeadView * bannerView;


@property(nonatomic ,strong)NSMutableArray * listArray;
@property(nonatomic ,strong)NSMutableArray * bannerArray;


@end

@implementation EMORecreationChildVC

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];

//    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    self.view.backgroundColor=KClearColor;

    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }

//    [self requestHomeBanner];
    [self requestRoomList];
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

-(void)requestRoomList
{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_get:api_room_channel_room param:@{@"page":@(self.page),@"channel_id":KIFISNULL(self.model.channleId)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }

            NSMutableArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (datas.count == 0) {
                [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.listArray addObjectsFromArray:datas];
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
    return  [tableView cellHeightForIndexPath:indexPath model:self.listArray[indexPath.row] keyPath:@"dataModel" cellClass:[EMONormalCell class] contentViewWidth:KSCREEN_W];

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
    EMONormalCell * cell =[tableView dequeueReusableCellWithIdentifier:EMONormalCellID forIndexPath:indexPath];

    if (!CheckArrayNull(self.listArray)) {
        cell.dataModel=self.listArray[indexPath.row];
    }
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
        EMOHomeRoomModel *model=self.listArray[indexPath.row];
        
        if (EMOLiveManager.shared.roomIdStr.length >0)
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
            }];
        }else
        {
            [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
        }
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
        [_tableView registerClass:[EMONormalCell class] forCellReuseIdentifier:EMONormalCellID];
        
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
//            [weakSelf requestHomeBanner];
            [weakSelf requestRoomList];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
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
