//
//  EMOMineFamilyVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/13.
//

#import "EMOMineFamilyVC.h"
#import "EMOMineFamilyCell.h"
#import "EMOFamilyHeaderCell.h"
#import "EMOFamilyRoomCell.h"
#import "EMOFamilyRanksController.h"

@interface EMOMineFamilyVC ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) UIButton* rightBtn;
@property (nonatomic, strong) UIButton* editBtn;
@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *idLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;
@property (weak, nonatomic) IBOutlet UIImageView *numImg;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *peoplesLab;
@property (strong, nonatomic) UIButton *joinBtn;
/// <#statements#>
@property (nonatomic, strong) UIButton   * exitBtn;


@property (nonatomic, strong) EMOFamilyModel   * model;
@property (nonatomic, assign) NSInteger    number;

@property (nonatomic, assign) BOOL is_join;

/// <#statements#>
@property (nonatomic, strong) NSMutableArray   * room_list;

@end

@implementation EMOMineFamilyVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.view.backgroundColor = FCOLOR(@"#F6F7F9");
    
    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"2022_4_1_5")];
    imgView.contentMode = 2;
    imgView.clipsToBounds=YES;
    [self.view addSubview:imgView];
    
    UIButton *backBtn = [UIButton buttonWithImage:@"EMO_nav_back_white"];
    [backBtn addTarget:self action:@selector(familyBackAction) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:backBtn];
    
    
    UIButton *rankBtn = [UIButton buttonWithImage:@"myfamilyrank"];
    [rankBtn addTarget:self action:@selector(familyRankAction) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:rankBtn];

    
    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.mas_equalTo(0);
        make.height.mas_equalTo(220);
    }];
    
    [backBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(kStatusBarHeight);
        make.size.mas_equalTo(SIZE(60, 44));
    }];
    [rankBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-10);
        make.centerY.mas_equalTo(backBtn);
    }];

    
//    _rightBtn = [UIButton buttonWithImage:@"2022_4_1_10"];
//    [_rightBtn setImage:IMAGE(@"2022_4_1_9") forState:UIControlStateSelected];
//    [_rightBtn addTarget:self action:@selector(rightMessageClick) forControlEvents:UIControlEventTouchUpInside];
//    [self.view addSubview:_rightBtn];
//    _rightBtn.hidden = YES;
//
//    _editBtn = [UIButton buttonWithImage:@"2022_4_1_8"];
//    [_editBtn addTarget:self action:@selector(rightEditClick) forControlEvents:UIControlEventTouchUpInside];
//    [self.view addSubview:_editBtn];
//    _editBtn.hidden = YES;
    
    [self.tbView mas_remakeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(kNavHeight);
    }];
    
    self.tbView.contentInset = UIEdgeInsetsMake(0, 0, kTabBottomHeight + 50 + 30, 0);
    
    [self.tbView registerCellNib:@"EMOMineFamilyCell"];
    [self.tbView registerCellNib:@"EMOFamilyHeaderCell"];
    [self.tbView registerCellNib:@"EMOFamilyRoomCell"];
    
    
    [self.view addSubview:self.joinBtn];
    
    [self.joinBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.bottom.mas_equalTo(-kTabBottomHeight-30);
    }];
    
    [self.view addSubview:self.exitBtn];
        
    [self.exitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.left.mas_equalTo(15);
        make.height.mas_equalTo(44);
        make.bottom.mas_equalTo(-kTabBottomHeight-30);
    }];
    
    self.exitBtn.cornerRadius=22;

    self.tbView.backgroundColor = UIColor.clearColor;
    self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];
    
    [self headerRefreshAction];
    
    self.tbView.hidden = YES;

}

- (void)bindFamilyDetail{
    if (self.model.user_id==USER.info.user_id)
    {
        [self.exitBtn setHidden:YES];

    }else
    {
        [self.exitBtn setHidden:!self.is_join];
    }

    [self.joinBtn setHidden:self.is_join];
}

- (void)familyBackAction{
    [self.navigationController popViewControllerAnimated:YES];
}
-(void)familyRankAction
{
    EMOFamilyRanksController *vc = [[EMOFamilyRanksController alloc]init];
    vc.guild_id=self.guild_id;
    vc.hidesBottomBarWhenPushed = YES;
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];

}
- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self getFamilyRequdstDetail];

}

- (void)getFamilyRequdstDetail{
    WS(weakSelf);
    [EMONetWork emo_get:api_guild_content param:@{@"guild_id":@(_guild_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            weakSelf.model = [EMOFamilyModel mj_objectWithKeyValues:response.data[@"guilds"]];
            weakSelf.room_list = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"rooms_info"]];

            weakSelf.is_join=[response.data[@"is_join"] boolValue];
            
            [weakSelf bindFamilyDetail];
            
            [weakSelf.tbView reloadData];
            
            weakSelf.tbView.hidden = NO;
        }
    }];
    
}

- (void)headerRefreshAction{
    self.page = 1;
    
    [self getFamilyRequestList];
}

- (void)footerRefreshAction{
    self.page ++;
    
    [self getFamilyRequestList];
}

- (void)getFamilyRequestList{
    WS(weakSelf);
    [EMONetWork emo_get:api_guild_user param:@{@"guild_id":@(_guild_id),@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSArray *datas = [EMOFamilyUserModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.number = [response.data[@"pageinfo"][@"total"] integerValue];
            weakSelf.peoplesLab.text = FORMAT(@"家族人员（%zd）",weakSelf.number);
            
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

    }];
    
}


// 退出家族
- (void)exitFmailyAction{
    WS(weakSelf);
    [EMOCommenMethods showAlertTitle:@"提 示" message:FORMAT(@"确定要退出%@家族吗",self.model.name) cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
    
        [EMONetWork emo_get:api_out_guild param:@{} succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc) {
                
                HUD(@"操作成功");
                [weakSelf.navigationController popViewControllerAnimated:YES];
            }
        }];
        
    }];
    
}

// 申请加入
- (void)joinAction:(UIButton *)sender {
    
    WS(weakSelf);

    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            EMOUserBindModel *bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];

            if (bindModel.is_real_name == 1) {
                
                [EMONetWork emo_post:api_in_guild param:@{@"guild_id":@(weakSelf.guild_id)} succ:^(EMOResponse * _Nonnull response) {
                    if (response.isSucc) {
                        HUD(@"申请成功，请耐心等待审核");
                    }
                }];
                
            }else{
                if (bindModel.is_real_name == 3) {
                    HUD(@"请先等待实名审核");
                    return;
                }
                HUD(@"请先实名认证");
                
                UIViewController *vc = [NSClassFromString(@"EMOAuthenticationVC") new];
                [weakSelf.navigationController pushViewController:vc animated:YES];
            }
        }
    }];
}



- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    if (indexPath.row == 0) {
        EMOFamilyHeaderCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOFamilyHeaderCell" forIndexPath:indexPath];
        cell.indexPath=indexPath;
        cell.number = self.number;
        
        [cell cellDataObj:self.model];
        
        return cell;
    }else if (indexPath.row == 1) {
        EMOMineFamilyCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMineFamilyCell" forIndexPath:indexPath];
        
        cell.fModel = self.model;
        cell.number = self.number;

        cell.dataArr = self.dataArr.mutableCopy;
        
        return cell;
    }
    
    EMOFamilyRoomCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOFamilyRoomCell" forIndexPath:indexPath];
    cell.fModel = self.model;

    cell.room_list = self.room_list;
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    if (self.model) {
        return 3;
    }
    
    return 0;
    
}
- (UIButton *)exitBtn
{
    if (!_exitBtn)
    {
        _exitBtn = [UIButton creatNormalButton:FCOLOR(@"#ffffff") contentAlig:0 font:PFSCBold(14) title:@"退出家族"];
        [_exitBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        [_exitBtn addTarget:self action:@selector(exitFmailyAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _exitBtn;

}
- (UIButton *)joinBtn
{
    if (!_joinBtn)
    {
        _joinBtn = [UIButton buttonWithImage:@"EMO_mine_53"];
        [_joinBtn addTarget:self action:@selector(joinAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _joinBtn;
}

@end
