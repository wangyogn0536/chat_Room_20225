//
//  EMORedPakgDetailChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMORedPakgDetailChildVC.h"
#import "EMORedpackDetailCell.h"
#import "EMORedDetailController.h"

@interface EMORedPakgDetailChildVC ()<UITableViewDelegate,UITableViewDataSource>

@end

@implementation EMORedPakgDetailChildVC

- (UIView *)listView{
    return self.view;
}



- (void)viewDidLoad {
    [super viewDidLoad];

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    
    [self.tbView registerCellNib:@"EMORedpackDetailCell"];
    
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
    [EMONetWork emo_post:api_redpakg_record param:@{@"type":self.isSend?@"1":@"2",@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            NSArray *datas = [EMORedpakeListModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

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
        
        if (weakSelf.dataArr.count == 0) {
            [weakSelf showEmpty:@"空空如也"];
        }else{
            [weakSelf hiddenEmpty];
        }
    }];
    
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMORedpackDetailCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORedpackDetailCell" forIndexPath:indexPath];
    
    cell.isSend = self.isSend;
    
    if (!CheckArrayNull(self.dataArr)) {
        [cell cellDataObj:self.dataArr[indexPath.row]];
    }
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    if (!self.isSend) {
        return;
    }
    
    EMORedpakeListModel *model = self.dataArr[indexPath.row];
    
    EMORedDetailController *vc = EMORedDetailController.new;
    vc.isSend = self.isSend;
    vc.redpakg_id = model.redpakg_id;
    [self.navigationController pushViewController:vc animated:YES];
    
}


@end
