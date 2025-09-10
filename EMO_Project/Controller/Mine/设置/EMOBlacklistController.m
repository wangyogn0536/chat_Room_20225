//
//  EMOBlacklistController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOBlacklistController.h"
#import "EMOBlackListTableCell.h"

@interface EMOBlacklistController ()<UITableViewDelegate,UITableViewDataSource,EMOBaseCellDelegate,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    StartIndex;
@property (nonatomic, assign) NSInteger    CurruentSequence;

@end

@implementation EMOBlacklistController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"黑名单";
    
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    [self.tbView registerCellNib:@"EMOBlackListTableCell"];
    [self.tbView setEmptyDataSetDelegate:self];
    [self.tbView setEmptyDataSetSource:self];

    
    self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];
//    self.tbView.mj_footer = [EMORefreshFooter footerWithRefreshingTarget:self refreshingAction:@selector(footerRefreshAction)];
    
    [self headerRefreshAction];
}

- (void)headerRefreshAction{
    _CurruentSequence = 0;
    _StartIndex = 0;
    
    self.page = 1;
    [EMOHUDManager.shareInstance show];

//    [self requestBlackAction];
    WS(weakSelf);
    [[RCCoreClient sharedCoreClient] getBlacklist:^(NSArray *blockUserIds) {
        dispatch_async(dispatch_get_main_queue(), ^{
            if (!CheckArrayNull(blockUserIds)) {
                [weakSelf requestBlackAction:[blockUserIds componentsJoinedByString:@","]];
            }else
            {
                [EMOHUDManager.shareInstance hide];
                [weakSelf.tbView.mj_header endRefreshing];
                [weakSelf.tbView reloadData];
            }

        });
    } error:^(RCErrorCode status) {
        [EMOHUDManager.shareInstance hide];

    }];
}

- (void)requestBlackAction:(NSString *)userIdsStr
{
    
    NSDictionary *dict = @{
        @"user_ids": KIFISNULL(userIdsStr),
    };
    WS(weakSelf);

    [EMONetWork emo_get:api_user_black_list param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
            
            NSArray *datas = [EMOUserInfoModel mj_objectArrayWithKeyValuesArray:response.data];
        
            if (weakSelf.page == 1) {
                [weakSelf.dataArr removeAllObjects];
            }
            
            
            if (datas.count == 0) {
                [weakSelf.tbView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.dataArr addObjectsFromArray:datas];
            
        }
        [EMOHUDManager.shareInstance hide];

        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView reloadData];
        
    }];
    
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOBlackListTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOBlackListTableCell" forIndexPath:indexPath];
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    cell.delegate = self;
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}


- (void)_tableviewSelect:(id)view index:(NSInteger)index{
    
    NSIndexPath *indexPath = [self.tbView indexPathForCell:(EMOBlackListTableCell *)view];
    EMOUserInfoModel *model = self.dataArr[indexPath.row];
    WS(weakSelf);
    
    [EMOHUDManager.shareInstance show];

    NSString * rcUserIdStr =[EMOAPPTool chatUserID:model.user_id];

    [[RCCoreClient sharedCoreClient] removeFromBlacklist:rcUserIdStr success:^{
        [EMOHUDManager.shareInstance hide];
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.dataArr removeObjectAtIndex:indexPath.row];
            
            [weakSelf.tbView reloadData];
        });

    } error:^(RCErrorCode status) {
        [EMOHUDManager.shareInstance hide];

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


@end
