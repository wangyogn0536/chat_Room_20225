//
//  NHomeViewController.m
//  EMO_Project
//
//  Created by 有事明天说 on 2025/8/28.
//

#import "NHomeViewController.h"
#import "EMOKuoLieViewController.h"
#import "EMOPartyViewController.h"
#import "EMOYuJianViewController.h"

#import "EMOMineRoomViewController.h"

#import "EMORecreationVC.h"

#import "EMORecommendChildVC.h"
#import "EMOUserAuthPopView.h"

#import "EMOCreatRoomFloatingView.h"

#import "EMOPartyHeadView.h"

#import "EMOCreatRoomView.h"
#import "NewHomeCollectionViewCell.h"
#import "NHomeHeaderView.h"

@interface NHomeViewController ()
@property (weak, nonatomic) IBOutlet UITableView *myTableView;
@property (nonatomic , strong) NHomeHeaderView * headerView;
@property(nonatomic ,strong)NSMutableArray * topArray;
@end

@implementation NHomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];

    [self requestXTRoomList];
  
//    self.myTableView.dataSource = self;
//    self.myTableView.delegate = self;
    self.headerView = [[NSBundle mainBundle] loadNibNamed:@"NHomeHeaderView" owner:self options:nil].firstObject;
    self.headerView.frame = CGRectMake(0, 0, self.view.bounds.size.width, kScreenHeight );
    self.myTableView.tableHeaderView = _headerView;
   
    WeakSelf
    _headerView.joinRoomBlock = ^(EMOHomeRoomModel * _Nonnull selectedModel) {
        [weakSelf joinRoom:selectedModel];
    };
    self.myTableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page+=1;
        [weakSelf requestHotRoomList];
    }];
    self.myTableView.mj_header=[MJRefreshHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf requestHotRoomList];
    }];
}



- (IBAction)topBtnClick:(UIButton *)sender {
    if (sender.tag == 1) {
        
        UIViewController *vc = [NSClassFromString(@"EMORanksController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:vc animated:YES];

    }else if (sender.tag == 2){
        if (EMOLiveManager.shared.roomIdStr.length >0)
        {
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            EMOCreatRoomView *creatRoomView = [[EMOCreatRoomView alloc]initWithFrame:RootVC.view.bounds isChooseModel:NO];
            [RootVC.view addSubview:creatRoomView];
            [creatRoomView startAnimation];
        }
    }else if (sender.tag == 3){
        UIViewController *vc = [NSClassFromString(@"EMOSarchRoomViewController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:vc animated:YES];
    }
}
//新厅推荐
- (void)requestXTRoomList{
    
    WS(weakSelf);
//    NSDictionary *dict = @{@"page":@(self.page)};

    [EMONetWork emo_get:api_room_new_room param:@{@"page":@"1"} succ:^(EMOResponse * _Nonnull response) {

        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.topArray=[NSMutableArray arrayWithArray:datas];
            [weakSelf requestHotRoomList];
        }
    }];
}

//热门
- (void)requestHotRoomList{
    
    [[EMOHUDManager shareInstance] show];

    NSDictionary *dict = @{@"page":@(self.page)};
    WS(weakSelf);
    [EMONetWork emo_get:api_hot_room param:dict succ:^(EMOResponse * _Nonnull response) {
        [weakSelf.myTableView.mj_footer endRefreshing];
        [weakSelf.myTableView.mj_header endRefreshing];

        if (response.isSucc&&!CheckDictNull(response.data))
        {

            NSMutableArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.dataArr = datas.copy;
            weakSelf.headerView.topArray = weakSelf.topArray;
            if (weakSelf.dataArr.count == 0) {
                [[EMOHUDManager shareInstance] showSuccess:@"没有更啦"];

            }else{
                weakSelf.headerView.dataArray = self.dataArr.copy;
                if (weakSelf.topArray.count >= 3) {
                    if (self.dataArr.count >= 2) {
                       
                        weakSelf.headerView.frame = CGRectMake(0, 0, self.view.bounds.size.width, kScreenHeight  + 300 );
                    }else{
                        weakSelf.headerView.frame = CGRectMake(0, 0, self.view.bounds.size.width, kScreenHeight );
                    }
                }else{
                    weakSelf.headerView.frame = CGRectMake(0, 0, self.view.bounds.size.width, kScreenHeight  - 200 );
                  
                }
              
                weakSelf.myTableView.tableHeaderView = weakSelf.headerView;

                [weakSelf.myTableView reloadData];
            }
         
        }

        [[EMOHUDManager shareInstance] hide];
        
    }];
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



@end
