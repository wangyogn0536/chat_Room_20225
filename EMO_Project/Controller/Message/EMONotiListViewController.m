//
//  EMONotiListViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMONotiListViewController.h"

#import "EMONotiListCell.h"

#import "EMODaShenViewController.h"

#import "EMOSkillStatusViewController.h"

#import "EMOOrderDetailViewController.h"
#import "EMOMainWalletVC.h"


@interface EMONotiListViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMONotiListViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.title=self.titleStr;
    self.fd_prefersNavigationBarHidden=NO;
    self.view.backgroundColor = FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventMessageRead, @{});

    [self requestNotiList];
}
-(void)requestNotiList
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_get:api_system_message_list param:@{@"page":@(self.page),@"type":@(self.type)} succ:^(EMOResponse * _Nonnull response) {
        NSArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data)){
            [[EMOHUDManager shareInstance] hide];

            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            datas = [EMOSystemModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        if (datas.count == 0) {
            [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
        }

        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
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
    return  [tableView cellHeightForIndexPath:indexPath model:self.listArray[indexPath.row] keyPath:@"model" cellClass:[EMONotiListCell class] contentViewWidth:KSCREEN_W];
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMONotiListCell * cell =[tableView dequeueReusableCellWithIdentifier:EMONotiListCellID forIndexPath:indexPath];
    if (!CheckArrayNull(self.listArray)) {
        cell.model=self.listArray[indexPath.row];

    }

    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;

}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOSystemModel  *model=self.listArray[indexPath.row];
    
    if (model.jump_type == 1) {
        
        [EMOAPPTool toWebController:model.title url:model.url navi:YES];
        
    }else if (model.jump_type == 2){
        
        [self joinRoom:model.url];
    }else if (model.jump_type == 3){
        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        singleChatVC.user_id = [EMOAPPTool chatUserID:model.url.integerValue];
        singleChatVC.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:singleChatVC animated:YES];

    }else if (model.jump_type == 4)
    {
        EMODaShenViewController * vc =[EMODaShenViewController new];
        [self.navigationController pushViewController:vc animated:YES];

    }else if (model.jump_type == 5)
    {
        if (!KStringIsNull(model.url))
        {
            NSArray * array =[model.url componentsSeparatedByString:@","];
            NSString * titleStr =FORMAT(@"%@",array.firstObject);
            NSString * skillIdStr;
            if (array.count>1)
            {
                skillIdStr =FORMAT(@"%@",array[1]);
            }
            NSString * skillcategoryid =FORMAT(@"%@",array.lastObject);
            EMOSkillStatusViewController * vc =[EMOSkillStatusViewController new];
            vc.titleStr=KIFISNULL(titleStr);
            vc.skillid=KIFISNULL(skillIdStr);
            vc.skillcategoryid=KIFISNULL(skillcategoryid);
            [self.navigationController pushViewController:vc animated:YES];
        }
        
    }else if (model.jump_type == 6)
    {
        WS(weakSelf);
        [EMOCommenMethods showAlertTitle:@"提示" message:KIFISNULL(model.content) cancelButtonTitle:@"拒绝" sureButtonTitle:@"接受" cancelBlock:^{
            [weakSelf opertaionFamilyIncomeSign:model.url IsAgree:0];
        } sureBlock:^{
            [weakSelf opertaionFamilyIncomeSign:model.url IsAgree:1];
        }];

    }else if (model.jump_type == 7)
    {
        EMOOrderDetailViewController * vc =[EMOOrderDetailViewController new];
        vc.orderId=KIFISNULL(model.url);
        [self.navigationController pushViewController:vc animated:YES];

    }else if (model.jump_type == 8)
    {
        EMOMainWalletVC * vc =[EMOMainWalletVC new];
        [self.navigationController pushViewController:vc animated:YES];
    }
}

-(void)opertaionFamilyIncomeSign:(NSString *)signId IsAgree:(NSInteger)isAgree
{
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_post:api_guild_accept_anchor param:@{@"sign_id":KIFISNULL(signId),@"is_agree":@(isAgree)} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            HUD(@"已成功处理");
        }
    }];
}
-(void)joinRoom:(NSString *)roomIdstr
{
    if (EMOLiveManager.shared.roomIdStr.length >0)
    {
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:roomIdstr]) { // 同一间房间
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{
                [EMOLiveManager.shared joinRoomAction:roomIdstr roomName:@"" pwd:@"" creat:NO];
            }];
        }
    }else
    {
        [EMOLiveManager.shared joinRoomAction:roomIdstr roomName:@"" pwd:@"" creat:NO];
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
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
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
        [_tableView registerClass:[EMONotiListCell class] forCellReuseIdentifier:EMONotiListCellID];
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestNotiList];
        }];
        _tableView.mj_footer =[EMORefreshFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf requestNotiList];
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
