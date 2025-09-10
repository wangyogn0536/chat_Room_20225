//
//  EMOPositiveViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/25.
//

#import "EMOPositiveViewController.h"

#import "EMOPositiveTableViewCell.h"


@interface EMOPositiveViewController ()<UITableViewDelegate,UITableViewDataSource>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMOPositiveViewController

- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor=WhiteColor;
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    
    [self requestHomeBanner];
}
- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"2"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
         
            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.listArray = [NSMutableArray arrayWithArray:banners];
        }
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView reloadData];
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
    return 110;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOPositiveTableViewCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOPositiveTableViewCellID forIndexPath:indexPath];
    cell.bannerModel=self.listArray[indexPath.row];

    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOBannerModel * bannerModel =self.listArray[indexPath.row];
    if ([bannerModel.jump_address containsString:@"http"]){

        [EMOAPPTool toWebController:bannerModel.title url:bannerModel.jump_address navi:YES];
        return;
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
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _tableView.delegate=self;
        _tableView.dataSource=self;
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
        [_tableView registerClass:[EMOPositiveTableViewCell class] forCellReuseIdentifier:EMOPositiveTableViewCellID];
        
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            [weakSelf requestHomeBanner];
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
