//
//  EMOPartyViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOPartyViewController.h"

#import "EMOPartyListModel.h"

#import "EMOPartTopRoomHeadView.h"

#import "EMOUserTJCell.h"

#import "EMONormalCell.h"

#import "EMOKuoLieTJCell.h"

#import "EMOPartyHeadView.h"

#import "EMOYujianCardModel.h"

#import "EMOHomeController.h"
#import "EMOLiveRoomViewController.h"


@interface EMOPartyViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)EMOPartyHeadView * headView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property(nonatomic ,strong)NSMutableArray * nomalArray;

@property(nonatomic ,strong)NSMutableArray * topArray;

@property(nonatomic ,strong)NSMutableArray * peopleArray;

@end

@implementation EMOPartyViewController

- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];

//    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    self.view.backgroundColor=KClearColor;

    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    CGFloat imgW =(KSCREEN_W-48)/4;
    CGFloat imgH =imgW*1.341;

    self.headView =[[EMOPartyHeadView alloc]initWithFrame:CGRectMake(0, 0, KSCREEN_W, imgH+152)];
    WS(weakSelf);

    self.headView.menuActionBlock = ^(NSInteger index) {
        UIViewController *vc = [NSClassFromString(@"EMORanksController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [weakSelf.navigationController pushViewController:vc animated:YES];
    };
    
    [self.tableView setTableHeaderView:self.headView];
    
    [self requestHomeBanner];
//    [self requestXTRoomList];
    [self requestPeopleRoomList];
}

- (void)requestNomalRoomList
{
    WS(weakSelf);
    [EMONetWork emo_get:api_hot_room param:@{@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        NSMutableArray *datas;
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.page==1)
            {
                [weakSelf.nomalArray removeAllObjects];
            }

            datas= [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            
            [weakSelf.nomalArray addObjectsFromArray:datas];
        }
        if (datas.count == 0) {
            [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
        }

//        [weakSelf sortListArray];
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView reloadData];

        
    }];

}

-(void)sortListArray
{
    [self.listArray removeAllObjects];
    if (CheckArrayNull(self.peopleArray))
    {
        for (int a=0; a<self.nomalArray.count; a++) {
            EMOHomeRoomModel * roomModel =self.nomalArray[a];
            EMOPartyListModel * model =[EMOPartyListModel new];
            model.typeIndenti=@"normal";
            model.normalModel=roomModel;
            [self.listArray addObject:model];
        }
    }else
    {
        if (CheckArrayNull(self.nomalArray))
        {
            EMOPartyListModel * model =[EMOPartyListModel new];
            model.typeIndenti=@"daren";
            model.userTjArray=self.peopleArray;
            [self.listArray addObject:model];
        }else
        {
            if (self.nomalArray.count==1)
            {
                EMOHomeRoomModel * roomModel =self.nomalArray.firstObject;
                EMOPartyListModel * model =[EMOPartyListModel new];
                model.typeIndenti=@"normal";
                model.normalModel=roomModel;
                [self.listArray addObject:model];
                EMOPartyListModel * model1 =[EMOPartyListModel new];
                model1.typeIndenti=@"daren";
                model1.userTjArray=self.peopleArray;
                [self.listArray addObject:model1];
            }else
            {
                int count =0;
                for (int a=0; a<self.nomalArray.count; a++) {
                    EMOHomeRoomModel * roomModel =self.nomalArray[a];
                    if (count==2)
                    {
                        EMOPartyListModel * model =[EMOPartyListModel new];
                        model.typeIndenti=@"daren";
                        model.userTjArray=self.peopleArray;
                        [self.listArray addObject:model];
                        
                        EMOPartyListModel * model1 =[EMOPartyListModel new];
                        model1.typeIndenti=@"normal";
                        model1.normalModel=roomModel;
                        [self.listArray addObject:model1];

                        count =0;
                    }else
                    {
                        EMOPartyListModel * model =[EMOPartyListModel new];
                        model.typeIndenti=@"normal";
                        model.normalModel=roomModel;
                        [self.listArray addObject:model];
                    }
                    count++;
                }

            }
        }
    }
}
- (void)requestPeopleRoomList{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_room_talent_room param:@{} succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            weakSelf.peopleArray=[NSMutableArray arrayWithArray:datas];
        }
        [weakSelf requestNomalRoomList];
    }];
    
}

- (void)requestXTRoomList{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_room_new_room param:@{} succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            weakSelf.topArray=[NSMutableArray arrayWithArray:datas];
        }
        [weakSelf.tableView reloadData];
    }];
    
}

- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"0"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
         
            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.headView.listArr = banners.mutableCopy;
            [weakSelf.tableView reloadData];
        }
    }];
}


#pragma mark  TableVeiwDatasource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 2;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    if (section==0)
    {
        if (CheckArrayNull(self.peopleArray))
        {
            return 0;
        }else
        {
            return 1;
        }
    }else
    {
        return self.nomalArray.count;
    }
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    if (indexPath.section==0)
    {
        if (CheckArrayNull(self.peopleArray)) {
            return CGFLOAT_MIN;
        }
        return  [tableView cellHeightForIndexPath:indexPath model:self.peopleArray keyPath:@"dataArray" cellClass:[EMOUserTJCell class] contentViewWidth:KSCREEN_W];
    }else if (indexPath.section==1)
    {
        if (CheckArrayNull(self.nomalArray)) {
            return CGFLOAT_MIN;
        }
        EMOHomeRoomModel * normalModel= self.nomalArray[indexPath.row];

        return  [tableView cellHeightForIndexPath:indexPath model:normalModel keyPath:@"dataModel" cellClass:[EMONormalCell class] contentViewWidth:KSCREEN_W];
    }
    return CGFLOAT_MIN;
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
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    if (section==1)
    {
        return 40;
    }
    return CGFLOAT_MIN;
}
-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    UIView *headView =[UIView new];
    
    UILabel *label =[UILabel labelWithText:@"热门房间" font:PFSCRegular(18) textColor:@"#000000" textAlignment:UITextAlignmentLeft];
//    label.frame=CGRectMake(15, 15, 100, 30);
    
//    EMOPartTopRoomHeadView * topView =[EMOPartTopRoomHeadView new];
//    topView.dataArray=self.topArray.mutableCopy;
//    WS(weakSelf);
//    topView.roomActionBlock = ^(EMOHomeRoomModel * _Nonnull model) {
//        [weakSelf joinRoom:model];
//    };

    [headView addSubview:label];
    label.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 15, 0, 25));
    return headView;

}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (indexPath.section==0)
    {
        EMOUserTJCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOUserTJCellID forIndexPath:indexPath];
        cell.dataArray=self.peopleArray;

        WS(weakSelf);
        cell.roomActionBlock = ^(EMOHomeRoomModel * _Nonnull model) {
            [weakSelf joinRoom:model];
        };
        [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
        return cell;
    }else
    {
        EMOHomeRoomModel * normalModel= self.nomalArray[indexPath.row];

        EMONormalCell * cell =[tableView dequeueReusableCellWithIdentifier:EMONormalCellID forIndexPath:indexPath];

        cell.dataModel=normalModel;
        [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
        return cell;
    }
    
//    UITableViewCell *tempCell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:nil];
//    tempCell.selectionStyle = UITableViewCellSelectionStyleNone;
//    tempCell.backgroundColor = KClearColor;
//    return tempCell;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    
    if (indexPath.section==1)
    {
        if (CheckArrayNull(self.nomalArray)) {
            return;
        }
        EMOHomeRoomModel * normalModel= self.nomalArray[indexPath.row];
        [self joinRoom:normalModel];

    }

}

-(void)joinRoom:(EMOHomeRoomModel *)model
{
    if (EMOLiveManager.shared.roomIdStr.length >0)
    {
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:IntToString(model.room_id)]) { // 同一间房间
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
            }];
        }
    }else
    {
        [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
    }
}
#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return FCOLOR(@"#FFFFFF");
}
- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView{
    return 100;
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
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOUserTJCell class] forCellReuseIdentifier:EMOUserTJCellID];
        [_tableView registerClass:[EMONormalCell class] forCellReuseIdentifier:EMONormalCellID];
        
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
//            [weakSelf requestXTRoomList];
            [weakSelf requestPeopleRoomList];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
//            [weakSelf requestXTRoomList];
            [weakSelf requestPeopleRoomList];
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
- (NSMutableArray *)topArray
{
    if (!_topArray)
    {
        _topArray=[NSMutableArray array];
    }
    return _topArray;
}

- (NSMutableArray *)nomalArray
{
    if (!_nomalArray)
    {
        _nomalArray=[NSMutableArray array];
    }
    return _nomalArray;
}


@end
