//
//  EMOReveivingOrderChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOReveivingOrderChildVC.h"

#import "EMOReceivingOrderCell.h"

#import "EMOYuJianTalkViewController.h"

@interface EMOReveivingOrderChildVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMOReveivingOrderChildVC

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad
{
    [super viewDidLoad];
    USER.talkOrderNum=0;
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    [self requestOrderList];
    if (self.vcType)
    {
        [self clearTalkNum];
    }else
    {
        EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});
    }
}
-(void)clearTalkNum
{
    [EMONetWork emo_get:api_playwith_clear_orders_nums param:@{} succ:^(EMOResponse * _Nonnull response) {
        EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});
    }];
}

-(void)requestOrderList
{
    [[EMOHUDManager shareInstance] show];
    
    NSString * apiStr;
    if (self.vcType==0)
    {
        apiStr =api_order_orders_center_dispatch;
    }else
    {
        apiStr=api_order_orders_center_taking;
    }
    
    WS(weakSelf);
    [EMONetWork emo_get:apiStr param:@{@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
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
    return  [tableView cellHeightForIndexPath:indexPath model:self.listArray[indexPath.row] keyPath:@"orderModel" cellClass:[EMOReceivingOrderCell class] contentViewWidth:KSCREEN_W];
    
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
    EMOReceivingOrderCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOReceivingOrderCellID forIndexPath:indexPath];

    cell.vcType=self.vcType;
    if (!CheckArrayNull(self.listArray))
    {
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

    }else if ([titleStr isEqualToString:@"抢单"])
    {
        if (EMOLiveManager.shared.roomIdStr.length >0)
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认退出" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared closeRoomAction:EMOLiveManager.shared.roomIdStr suc:^{
                    [weakSelf holdOrder:model];
                }];
            }];
        }else
        {
            [self holdOrder:model];
        }

    }else if ([titleStr isEqualToString:@"接受订单"])
    {
        [self acceptOrder:model];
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
            [weakSelf requestOrderList];
            HUD(@"订单已取消");
        }
    }];
}
-(void)acceptOrder:(EMOOrderModel *)orderModel
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_accept_order param:@{@"order_id":orderModel.orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf requestOrderList];
            [weakSelf sendRefreshMessage];
            
            EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
            singleChatVC.user_id=[EMOAPPTool chatUserID:orderModel.user_id.integerValue];
            singleChatVC.hidesBottomBarWhenPushed = YES;
            [weakSelf.navigationController pushViewController:singleChatVC animated:YES];
        }
    }];
}

-(void)holdOrder:(EMOOrderModel *)orderModel
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_get_dispatch_order param:@{@"order_id":orderModel.orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf requestOrderList];
            HUD(@"抢单成功");
            EMOYuJianTalkViewController * talkVC =[EMOYuJianTalkViewController new];
            orderModel.play_avatar=USER.info.avatar;
            orderModel.play_nickname=USER.info.nickname;
            orderModel.play_user_id=IntToString(USER.info.user_id);
            talkVC.orderModel=orderModel;
            talkVC.currentTypeStr=[orderModel.is_yujian isEqualToString:@"1"]?@"心动连麦":@"挚爱连麦";
            talkVC.status=1;
            [weakSelf.navigationController pushViewController:talkVC animated:YES];
        }
    }];
}
-(void)sendRefreshMessage
{
    RCTextMessage * message =[RCTextMessage messageWithContent:@"ChatOrderRefresh"];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    messageModel.opt=@"ChatOrderRefresh";
    message.extra=[messageModel mj_JSONString];

    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
        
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
        [_tableView registerClass:[EMOReceivingOrderCell class] forCellReuseIdentifier:EMOReceivingOrderCellID];

        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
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
