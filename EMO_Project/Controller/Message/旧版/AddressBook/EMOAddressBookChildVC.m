//
//  EMOAddressBookChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOAddressBookChildVC.h"
#import "EMOAddressBookCell.h"

@interface EMOAddressBookChildVC ()<UITableViewDelegate,UITableViewDataSource,EMOBaseCellDelegate,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@end

@implementation EMOAddressBookChildVC

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(54);
    }];
    
    [self.tbView registerCellNib:@"EMOAddressBookCell"];
    self.tbView.rowHeight = 70;

    self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];
    self.tbView.mj_footer = [EMORefreshFooter footerWithRefreshingTarget:self refreshingAction:@selector(footerRefreshAction)];
    self.tbView.emptyDataSetSource = self;
    self.tbView.emptyDataSetDelegate = self;

    [self.tbView.mj_header beginRefreshing];
}

- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self headerRefreshAction];
}

- (void)headerRefreshAction{
    self.page = 1;
    
    [self getFollowerRequest];
}

- (void)footerRefreshAction{
    self.page ++;
    
    [self getFollowerRequest];
}
- (void)getFollowerRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_follower_list param:@{@"type":@(self.type),@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            NSArray *datas = [EMOUserInfoModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (response.isSucc) {
                
                if (weakSelf.page == 1) {
                    [weakSelf.dataArr removeAllObjects];
                }
                                
                if (datas.count == 0) {
                    [weakSelf.tbView.mj_footer endRefreshingWithNoMoreData];
                }
                
                [weakSelf.dataArr addObjectsFromArray:datas];
                
            }
        }
        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView.mj_footer endRefreshing];
        [weakSelf.tbView reloadData];
        
        
    }];
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    EMOAddressBookCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOAddressBookCell" forIndexPath:indexPath];
    
    cell.type = self.type;
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    cell.delegate = self;
    
    return cell;
    
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOUserInfoModel *model = self.dataArr[indexPath.row];
    EMOUserDetailController *vc = [EMOUserDetailController new];
    vc.user_id = model.user_id;
    [self.navigationController pushViewController:vc animated:YES];
    
}

- (void)_tableviewSelect:(id)view index:(NSInteger)index{
    
    [self getFollowerRequest];
    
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
