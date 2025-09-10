//
//  EMORoomRowWheatView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMORoomRowWheatView.h"
#import "EMORoomRowWheatCell.h"

@interface EMORoomRowWheatView ()<UITableViewDelegate,UITableViewDataSource,EMOBaseCellDelegate>

/** title lab  */
@property (nonatomic, strong) UILabel   * titleLab;
/** table view  */
@property (nonatomic, strong) UITableView   * tbView;
/** button  */
@property (nonatomic, strong) UIButton   * bottomBtn;

@end

@implementation EMORoomRowWheatView


- (UIButton *)bottomBtn{
    if (!_bottomBtn) {
        _bottomBtn = [UIButton creatNormalButton:FCOLOR(@"#222222") contentAlig:0 font:PFSCMedium(15) title:@"取消排队"];
        [_bottomBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        [_bottomBtn setTitleColor:FCOLOR(@"#ffffff") forState:UIControlStateSelected];
        [_bottomBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self.mainView addSubview:_bottomBtn];
    }
    return _bottomBtn;
}

- (UITableView *)tbView{
    if (!_tbView) {
        UITableView *tbView = [[UITableView alloc]init];
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.rowHeight = 60;
        tbView.estimatedRowHeight = 50;
        tbView.backgroundColor = KClearColor;
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [self.mainView addSubview:tbView];
        [tbView registerCellNib:@"EMORoomRowWheatCell"];
        _tbView = tbView;
    }
    return _tbView;
}

- (UILabel *)titleLab{
    if (!_titleLab) {
        _titleLab = [UILabel labelWithText:@"排麦队列" font:PFSCMedium(15) textColor:@"#141414" textAlignment:0];
    }
    return _titleLab;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#ffffff");
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(357 + kTabBottomHeight);
            make.height.mas_equalTo(357 + kTabBottomHeight);
        }];
        
        UIView *view = [UIView new];
        view.backgroundColor = [UIColor whiteColor];
        [self.mainView addSubview:view];
        
        [view addSubview:self.titleLab];
        
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.top.bottom.mas_equalTo(0);
        }];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.mas_equalTo(0);
            make.height.mas_equalTo(43);
        }];
        
        [self.bottomBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.bottom.mas_equalTo(-kTabBottomHeight);
            make.height.mas_equalTo(44);
        }];
        self.bottomBtn.cornerRadius=22;
        
        [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(view.mas_bottom);
            make.bottom.mas_equalTo(self.bottomBtn.mas_top);
        }];
                
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:10];
        
        [self EMOAddNotifiCationEvent];

    }
    return self;
}
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param
{
    if (event==EMOActionEventRoomApplyCount) {
        
        NSString * wheat =FORMAT(@"%@",param[@"wheat"]);
        
        if (wheat.integerValue!=100)
        {
            self.roomUserDetail.wheat=wheat.integerValue;
        }
        [self roomWheatListRequest];
    }
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMORoomRowWheatCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomRowWheatCell" forIndexPath:indexPath];
    
    cell.wheat = _wheat;
    cell.manager = _roomUserDetail.manager;
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    cell.delegate = self;
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    return self.dataArr.count;
    
}

- (void)buttonAction:(UIButton *)sender
{
    if ([sender.titleLabel.text isEqualToString:@"我要上麦"])
    {
        [self applyUpWheatRequest:1];
    }else{
        [self applyUpWheatRequest:0];
    }
    
}

// 申请上麦
- (void)applyUpWheatRequest:(NSInteger)type{
    WS(weakSelf);
    //0取消 1申请
    if (type==1)
    {
        [EMOLiveManager.shared userRequestSeatSuccess:^{
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf roomWheatListRequest];
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomPeopleViewRefresh,@{});
            });

        }];
    }else
    {
        [EMOLiveManager.shared userCancelRequestSeatSuccess:^{
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf closeView];
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomPeopleViewRefresh,@{});
            });

        }];
    }

}

- (void)startAnimation{
    
    [super startAnimation];
    
    
    if (self.roomUserDetail.manager>0) {
        
        [self.bottomBtn mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(0);
        }];
        
        self.bottomBtn.hidden = YES;
    }
    
    [self roomWheatListRequest];
}

- (void)roomWheatListRequest{
    WS(weakSelf);
    
    [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
        
        if (!CheckArrayNull(listArray))
        {
            [EMONetWork emo_get:api_room_chat_apply_list param:@{@"user_id":[listArray componentsJoinedByString:@","]} succ:^(EMOResponse * _Nonnull response) {
                if (response.isSucc&&!CheckArrayNull(response.data)){

                    weakSelf.dataArr = [EMOUserInfo mj_objectArrayWithKeyValuesArray:response.data];
                    
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [weakSelf.tbView reloadData];

                        [weakSelf topTitleRefresh];
                    });

                }
            }];

        }else
        {
            weakSelf.dataArr=[NSMutableArray array];

            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.tbView reloadData];

                [weakSelf topTitleRefresh];
            });
        }
    }];

    
}

-(BOOL)listIsHaveMine
{
    BOOL isHave=NO;
    for (EMOUserInfo * userInfo in self.dataArr)
    {
        if (userInfo.user_id==self.roomUserDetail.user_id)
        {
            isHave=YES;
            break;
        }
    }
    return isHave;
}

-(NSInteger)getMineSort
{
    NSInteger sort=0;
    for (int a=0; a<self.dataArr.count; a++)
    {
        EMOUserInfo * userInfo =self.dataArr[a];
        if (userInfo.user_id==self.roomUserDetail.user_id)
        {
            sort=a;
            break;
        }
    }
    return sort;
}

- (void)topTitleRefresh{
    
    NSString *titleStr;
    
    if (self.roomUserDetail.manager==0)
    {
        [self.bottomBtn mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(44);
        }];
        
        self.bottomBtn.hidden = NO;

        if ([self listIsHaveMine])
        {
            titleStr = FORMAT(@"你当前麦序：%zd",[self getMineSort]+1);

            [self.bottomBtn setTitle:@"取消排队" forState:UIControlStateNormal];

        }else
        {
            titleStr = FORMAT(@"排队队列：%zd人",self.dataArr.count);
            if (self.roomUserDetail.wheat>=0)
            {
                [self.bottomBtn mas_updateConstraints:^(MASConstraintMaker *make) {
                    make.height.mas_equalTo(0);
                }];
                
                self.bottomBtn.hidden = YES;
            }else
            {
                [self.bottomBtn setTitle:@"我要上麦" forState:UIControlStateNormal];
            }

        }

    }else
    {
        titleStr = FORMAT(@"排队队列：%zd人",self.dataArr.count);
        
        [self.bottomBtn mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(0);
        }];
        
        self.bottomBtn.hidden = YES;

    }
    self.titleLab.text = titleStr;
    
}


- (void)_tableviewSelect:(id)view index:(NSInteger)index{
    
    [self closeView];
    
}

-(void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
