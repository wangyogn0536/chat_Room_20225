//
//  EMOMineVisitorsVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOMineVisitorsVC.h"
#import "EMOMineVisitorsCell.h"

@interface EMOMineVisitorsVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (weak, nonatomic) IBOutlet UILabel *num1;
@property (weak, nonatomic) IBOutlet UILabel *num2;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    new_visitor_count;
@property (nonatomic, assign) NSInteger    total;

@end

@implementation EMOMineVisitorsVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"我的主页访客";
    [self.tbView setEmptyDataSetDelegate:self];
    [self.tbView setEmptyDataSetSource:self];

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(self.titleLab.mas_bottom).offset(4);
    }];
    
    [self.tbView registerCellNib:@"EMOMineVisitorsCell"];
    WS(weakSelf);
    self.tbView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
        [weakSelf requestUserInfo];
    }];

    [self requestUserInfo];
}

- (void)requestUserInfo{
    WS(weakSelf);
    [EMONetWork emo_get:api_visit_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            NSArray *datas = [EMOUserInfoModel mj_objectArrayWithKeyValuesArray:response.data[@"list"][@"list"]];

            weakSelf.num1.text = IntToString([response.data[@"list"][@"total"] integerValue]) ;
            weakSelf.num2.text = IntToString([response.data[@"list"][@"new_visitor_count"] integerValue]);
            
            weakSelf.dataArr=[NSMutableArray arrayWithArray:datas];
        }
        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView reloadData];

    }];
    
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOMineVisitorsCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMineVisitorsCell" forIndexPath:indexPath];
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOAccountModel *model = self.dataArr[indexPath.row];
    EMOUserDetailController *vc = EMOUserDetailController.new;
    vc.user_id = model.user_id;
    [self.navigationController pushViewController:vc animated:YES];
    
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
