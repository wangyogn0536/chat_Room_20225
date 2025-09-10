//
//  EMORedDetailController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/18.
//

#import "EMORedDetailController.h"
#import "EMORedpackDetailCell.h"
#import "EMORedpackDetailListCell.h"

@interface EMORedDetailController ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) EMORedpakeModel   * model;

@end

@implementation EMORedDetailController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"红包详情";
    
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    
    [self.tbView registerCellNib:@"EMORedpackDetailCell"];
    [self.tbView registerCellNib:@"EMORedpackDetailListCell"];
    
    self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];
    self.tbView.mj_footer = [EMORefreshFooter footerWithRefreshingTarget:self refreshingAction:@selector(footerRefreshAction)];
    
    [self headerRefreshAction];

}

- (void)headerRefreshAction{
    self.page = 1;
    
    [self getRedpackDetailRequest];
}

- (void)footerRefreshAction{
    self.page ++;
    
    [self getRedpackDetailRequest];
}

- (void)getRedpackDetailRequest{
    
    WS(weakSelf);
    [EMONetWork emo_post:api_redpakg_detail param:@{@"id":@(self.redpakg_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.model = [EMORedpakeModel mj_objectWithKeyValues:response.data[@"info"]];
            
            NSArray *datas = [EMORedpakeModel mj_objectArrayWithKeyValuesArray:response.data[@"info"][@"receive_list"]];

            if (weakSelf.page == 1) {
                [weakSelf.dataArr removeAllObjects];
            }
            
            [weakSelf.tbView.mj_footer endRefreshing];
            
            if (datas.count == 0) {
                [weakSelf.tbView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.dataArr addObjectsFromArray:datas];
            
        }else{
            
            [weakSelf.tbView.mj_header endRefreshing];
            [weakSelf.tbView.mj_footer endRefreshing];

        }
        
        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView reloadData];
        
    }];
    
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    if (indexPath.row == 0) {
        
        EMORedpackDetailListCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORedpackDetailListCell" forIndexPath:indexPath];
        
        [cell cellDataObj:self.model];
        
        return cell;
    }
    
    EMORedpackDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORedpackDetailCell" forIndexPath:indexPath];
    
    cell.isSend = NO;
    cell.type = self.model.type;
    cell.imgView.image = IMAGE(@" ");
    cell.cons_w.constant = 0;
    cell.model = self.dataArr[indexPath.row-1];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    if (!self.model) {
        return 0;
    }
    
    return self.dataArr.count + 1;
}


@end
