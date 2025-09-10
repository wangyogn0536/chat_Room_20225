//
//  EMOCharmWithdrawalVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOCharmWithdrawalVC.h"
#import "EMOMainCharmCell.h"

@interface EMOCharmWithdrawalVC ()<UITableViewDelegate,UITableViewDataSource,EMOBaseCellDelegate>

/** 金币  */
@property (nonatomic, assign) NSInteger    coin;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * order_no;

/** <#statements#>  */
@property (nonatomic, strong) EMOUserBindModel   * bindModel;
/** <#statements#>  */
@property (nonatomic, strong) EMOAccountBindModel   * accountModel;

/** <#statements#>  */
@property (nonatomic, assign) CGFloat   charmValue;

@end

@implementation EMOCharmWithdrawalVC


- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"魅力值提现";
     
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    [self.tbView registerCellNib:@"EMOMainCharmCell"];
    
    self.tbView.rowHeight = 740;
    
    [self EMOAddNotifiCationEvent];
}
/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
 
    if (event == EMOActionEventWechatLogin){
        
 
        NSDictionary *dict = @{@"type":@"1",
                               @"name":param[@"nickName"],
                               @"account":param[@"openid"]
        };
        WS(weakSelf);
        [EMONetWork emo_post:api_bind_withdrawal_info param:dict succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc) {
                
                [weakSelf getUserBindCheck];
            }
            HUD(@"操作成功");
        }];

    }

}

- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.charmValue = [response.data[@"diamond"] floatValue];
            
            [weakSelf.tbView reloadData];
        }
        
    }];
    
}


- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self getWalletRequest];
    [self getUserBindCheck];
}

- (void)getUserBindCheck{
    WS(weakSelf);
    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];
            weakSelf.accountModel = [EMOAccountBindModel mj_objectWithKeyValues:response.data[@"withdrawal"]];
            
        }
        
        [weakSelf.tbView reloadData];

    }];
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOMainCharmCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMainCharmCell" forIndexPath:indexPath];
    
    cell.bindModel = self.bindModel;
    cell.accountModel = self.accountModel;
    cell.charmValue = self.charmValue;
    
    if (_bindModel) {
        [cell cellDataObj:nil];
    }
    
    cell.delegate = self;
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (void)_tableviewSelect:(id)view index:(NSInteger)index{
    
    [self getWalletRequest];
    [self getUserBindCheck];
}

@end
