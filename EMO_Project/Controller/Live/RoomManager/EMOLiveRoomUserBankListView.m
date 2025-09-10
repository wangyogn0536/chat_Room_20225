//
//  EMOLiveRoomUserBankListView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import "EMOLiveRoomUserBankListView.h"

#import "EMOLiveRoomBankListCell.h"

#import "EMOLiveRoomBankUserBottomView.h"


@interface EMOLiveRoomUserBankListView ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)EMOLiveRoomBankUserBottomView * bottomView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property(nonatomic ,assign)NSInteger page;

@end

@implementation EMOLiveRoomUserBankListView

- (UIView *)listView{
    return self;
}

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor = UIColor.clearColor;
        
        [self addSubview:self.tableView];
        self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

//        [self addSubview:self.bottomView];
//        self.bottomView.sd_layout
//        .leftSpaceToView(self, 0)
//        .rightSpaceToView(self, 0)
//        .bottomSpaceToView(self, 0)
//        .heightIs(68+kSafeBottomSpace);

        self.page=1;
        [self headerRefreshAction];
    }
    return self;
}

- (void)headerRefreshAction{
    
    NSInteger type = 0;
    if (_index == 0) {
        if (_type == 0) {
            type = 6;
        }else if (_type == 1){
            type = 5;
        }else{
            type = 4;
        }
        
    }else{
        if (_type == 0) {
            type = 2;
        }else if (_type == 1){
            type = 1;
        }else{
            type = 0;
        }
    }
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_get:api_rank_room_list param:@{@"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),@"type":@(type)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)){

            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }
            NSArray * datas= [EMORoomRankModel mj_objectArrayWithKeyValuesArray:response.data];
            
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

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 72;
}
- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOLiveRoomBankListCell *cell = [tableView dequeueReusableCellWithIdentifier:EMOLiveRoomBankListCellID forIndexPath:indexPath];
    
    cell.sd_indexPath = indexPath;

    if (!CheckArrayNull(self.listArray)) {
        cell.dataModel=self.listArray[indexPath.row];
    }
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.listArray.count;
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
- (NSAttributedString *)descriptionForEmptyDataSet:(UIScrollView *)scrollView
{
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
        [_tableView registerClass:[EMOLiveRoomBankListCell class] forCellReuseIdentifier:EMOLiveRoomBankListCellID];

        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf headerRefreshAction];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
            [weakSelf headerRefreshAction];
        }];
    }
    return _tableView;
}
- (EMOLiveRoomBankUserBottomView *)bottomView
{
    if (!_bottomView)
    {
        _bottomView =[EMOLiveRoomBankUserBottomView new];
    }
    return _bottomView;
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
