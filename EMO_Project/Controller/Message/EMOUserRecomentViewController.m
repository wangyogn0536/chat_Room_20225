//
//  EMOUserRecomentViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOUserRecomentViewController.h"

#import "EMORecommentUserCell.h"

#import "EMORecomentUserModel.h"


@interface EMOUserRecomentViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMOUserRecomentViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self requestRecomentList];

}
- (void)viewDidLoad {
    [super viewDidLoad];

    self.title=@"新用户推荐";
    self.fd_prefersNavigationBarHidden=NO;
    self.view.backgroundColor = FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    
}


-(void)requestRecomentList
{
    WS(weakSelf);
    [EMONetWork emo_get:api_order_get_new_user param:@{@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        NSArray *datas;
        if (response.isSucc&&!CheckArrayNull(response.data)){
            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            datas= [EMORecomentUserModel mj_objectArrayWithKeyValuesArray:response.data];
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

-(void)userRecoment:(NSString *)userId
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_get:api_order_new_order param:@{@"to_user_id":KIFISNULL(userId)} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            HUD(@"抢单成功");

            NSString * idStr =FORMAT(@"%@",response.data[@"new_orde_id"]);
            dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.75 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
                singleChatVC.recommentId=idStr;
                singleChatVC.user_id=[EMOAPPTool chatUserID:userId.integerValue];
                singleChatVC.hidesBottomBarWhenPushed = YES;
                [weakSelf.navigationController pushViewController:singleChatVC animated:YES];
            });
        }else
        {
            [weakSelf requestRecomentList];
        }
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
    return  130;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMORecommentUserCell * cell =[tableView dequeueReusableCellWithIdentifier:EMORecommentUserCellID forIndexPath:indexPath];
    cell.model=self.listArray[indexPath.row];
    WS(weakSelf);
    cell.recommentBlock = ^(EMORecomentUserModel * _Nonnull model, NSString * _Nonnull textStr) {
        if ([textStr containsString:@"立即抢聊"])
        {
            [weakSelf userRecoment:model.recomentId];
        }
    };
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;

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
        [_tableView registerClass:[EMORecommentUserCell class] forCellReuseIdentifier:EMORecommentUserCellID];
        WS(weakSelf);
        _tableView.mj_header = [MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestRecomentList];
        }];
        _tableView.mj_footer = [MJRefreshBackFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf requestRecomentList];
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
