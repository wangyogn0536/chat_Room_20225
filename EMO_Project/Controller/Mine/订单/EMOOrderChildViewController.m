//
//  EMOOrderChildViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOOrderChildViewController.h"

#import "EMOOrderListCell.h"
#import "EMOOrderDetailViewController.h"


@interface EMOOrderChildViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMOOrderChildViewController

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    if (USER.orderNeedRefresh)
    {
        [self requestOrderList];
        USER.orderNeedRefresh=NO;
    }
}
- (void)viewDidLoad
{
    [super viewDidLoad];

    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    [self EMOAddNotifiCationEvent];

    [self requestOrderList];
    
    
}
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    if (event==EMORYActionEventOrderRefresh)
    {
        [self requestOrderList];

    }
}

-(void)requestOrderList
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_get:api_order_order_list param:@{@"page":@(self.page),@"type":@(USER.info.orderStatus),@"status":@(self.status)} succ:^(EMOResponse * _Nonnull response) {
        NSArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data)){
            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            datas= [EMOOrderModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        if (datas.count == 0) {
            [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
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
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.listArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return  [tableView cellHeightForIndexPath:indexPath model:self.listArray[indexPath.row] keyPath:@"orderModel" cellClass:[EMOOrderListCell class] contentViewWidth:KSCREEN_W];
    
}
-(UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section
{
    UIView *footView =[UIView new];
    
    return footView;
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section
{
    return 10;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOOrderListCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOOrderListCellID forIndexPath:indexPath];

    if (!CheckArrayNull(self.listArray)) {
        cell.orderModel=self.listArray[indexPath.row];
    }
    WS(weakSelf);
    cell.touchActionBlock = ^(EMOOrderModel * _Nonnull orderModel, NSString * _Nonnull opertionStr) {
        
        [weakSelf orderOperationWith:opertionStr orderModel:orderModel];
        
    };
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}
-(void)orderOperationWith:(NSString *)titleStr orderModel:(EMOOrderModel *)model
{
    WS(weakSelf);
    if ([titleStr isEqualToString:@"取消订单"])
    {
        [EMOCommenMethods showAlertTitle:@"提示" message:@"是否确定取消订单，取消订单后资金原路返回" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{} sureBlock:^{
            [weakSelf cancleOrder:model.orderId];
        }];

    }else if ([titleStr isEqualToString:@"完成订单"])
    {
        [self finishOrder:model.orderId];
    }else if ([titleStr isEqualToString:@"再来一单"])
    {
        EMOSkillModel * skillModel =[EMOSkillModel new];
        skillModel.name=model.order_title;
        skillModel.unit=model.unit;
        skillModel.skill_id=model.skill_id;
        skillModel.set_price=model.certification_skill_price;

        [self pushWithName:@"EMOGoOrderViewController" params:@{@"model":skillModel,@"userIdStr":model.play_user_id}];

    }else if ([titleStr isEqualToString:@"联系TA"])
    {
        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        singleChatVC.user_id = [EMOAPPTool chatUserID:model.user_id.integerValue];

        [self.navigationController pushViewController:singleChatVC animated:YES];

    }else if ([titleStr isEqualToString:@"接受订单"])
    {
        [self acceptOrder:model.orderId];

    }else if ([titleStr isEqualToString:@"投诉"])
    {
        [self pushWithName:@"EMOOrderReportViewController" params:@{@"orderId":model.orderId}];
    }
    
}

-(void)cancleOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_cancel_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            USER.orderNeedRefresh=YES;

            [weakSelf requestOrderList];
            HUD(@"订单已取消");
        }
    }];
}
-(void)acceptOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_accept_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            USER.orderNeedRefresh=YES;

            [weakSelf requestOrderList];
            HUD(@"订单已接受");
        }
    }];
}

-(void)finishOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_finish_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            USER.orderNeedRefresh=YES;

            [weakSelf requestOrderList];
            HUD(@"订单已完成");
        }
    }];
}


-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOOrderModel * model=self.listArray[indexPath.row];

    EMOOrderDetailViewController * detailVC =[EMOOrderDetailViewController new];
    detailVC.orderId=model.orderId;
    [self.navigationController pushViewController:detailVC animated:YES];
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
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOOrderListCell class] forCellReuseIdentifier:EMOOrderListCellID];

        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestOrderList];
        }];
        _tableView.mj_footer=[MJRefreshBackFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf requestOrderList];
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
