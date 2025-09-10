//
//  EMOGiftChildController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/29.
//

#import "EMOGiftChildController.h"
#import "EMOGiftDetailChildCell.h"

@interface EMOGiftChildController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>


@end

@implementation EMOGiftChildController

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(44);
    }];
    [self.tbView registerCellNib:@"EMOGiftDetailChildCell"];
    
    [self.tbView setEmptyDataSetDelegate:self];
    [self.tbView setEmptyDataSetSource:self];

    self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];
    self.tbView.mj_footer = [EMORefreshFooter footerWithRefreshingTarget:self refreshingAction:@selector(footerRefreshAction)];
    
    [self headerRefreshAction];
}

- (void)headerRefreshAction{
    self.page = 1;
    
    [self getWalletRequest];
}

- (void)footerRefreshAction{
    self.page ++;
    
    [self getWalletRequest];
}

- (void)getWalletRequest{
    
    NSDictionary *dict = @{
            @"page":@(self.page),
            @"type":@(self.isSendGift)
        };
 
    WS(weakSelf);
    [EMONetWork emo_get:api_user_gift_record param:dict succ:^(EMOResponse * _Nonnull response) {

        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSArray *datas = [EMOGiftModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (weakSelf.page == 1) {
                [weakSelf.dataArr removeAllObjects];
            }
            
            [weakSelf.tbView.mj_footer endRefreshing];
            
            if (datas.count == 0) {
                [weakSelf.tbView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.dataArr addObjectsFromArray:datas];
            
        }
        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView.mj_footer endRefreshing];
        [weakSelf.tbView reloadData];
        
        
    }];
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOGiftDetailChildCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOGiftDetailChildCell" forIndexPath:indexPath];
        
    cell.isSendGift = self.isSendGift;
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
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
