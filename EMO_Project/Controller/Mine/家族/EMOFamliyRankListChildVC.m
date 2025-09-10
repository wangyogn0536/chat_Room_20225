//
//  EMOFamliyRankListChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOFamliyRankListChildVC.h"
#import "EMOFamilyBankListCell.h"

@interface EMOFamliyRankListChildVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@end

@implementation EMOFamliyRankListChildVC

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.page=1;

    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    
    [self requestRankList];

}
- (void)requestRankList{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_get:api_rank_family_list param:@{@"guild_id":@(self.guild_id),@"rank_type":@(self.type)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc)
        {
            [weakSelf.listArray removeAllObjects];
            NSArray *datas= [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data];
            [weakSelf.listArray addObjectsFromArray:datas];
            if (datas.count == 0) {
                [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
            }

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
- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.listArray.count;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 72;
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOFamilyBankListCell *cell = [tableView dequeueReusableCellWithIdentifier:EMOFamilyBankListCellID forIndexPath:indexPath];
    cell.sd_indexPath = indexPath;
    cell.dataModel=self.listArray[indexPath.row];
    
    return cell;
}


- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
}


#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return FCOLOR(@"#FFFFFF");
}
- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView{
    return 0;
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
        [_tableView registerClass:[EMOFamilyBankListCell class] forCellReuseIdentifier:EMOFamilyBankListCellID];

        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestRankList];
        }];
//        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
//            weakSelf.page+=1;
//            [weakSelf requestRankList];
//        }];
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
