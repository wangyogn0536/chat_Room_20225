//
//  EMOMainWalletVC.m
//  iOS_Project
//
//  Created by 张维 on 2021/8/23.
//

#import "EMOMainWalletVC.h"
#import "EMOMainWalletListCell.h"
#import "EMOPurchaseTool.h"

@interface EMOMainWalletVC ()<UITableViewDelegate,UITableViewDataSource,EMOBaseCellDelegate,EMOPurchaseToolDelegate>

/** 金币  */
@property (nonatomic, assign) NSInteger    coin;

/* <#name#> */
@property(nonatomic, assign) BOOL    isOK;

/** order_no  */
@property (nonatomic, copy) NSString   * order_no;

/// <#statements#>
@property (nonatomic, assign) BOOL    webpay;

@end

@implementation EMOMainWalletVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"我的钱包";
    
    UIButton *rightBtn= [UIButton creatNormalButton:FCOLOR(@"#8886FF") contentAlig:0 font:PFSCBold(14) title:@"明细"];
    [rightBtn addTarget:self action:@selector(rightActionClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:rightBtn];
    
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];
    [self.tbView registerCellNib:@"EMOMainWalletListCell"];
    
    WS(weakSelf);
    self.tbView.mj_header =[EMORefreshHeader headerWithRefreshingBlock:^{
        [weakSelf getWalletRequest];
    }];

    self.tbView.rowHeight = KSCREEN_H-kNavHeight;
    
    [self EMOAddNotifiCationEvent];

    [self getWalletRequest];
    
//    //获取单例
//    EMOPurchaseTool *IAPTool = [EMOPurchaseTool defaultTool];
//    IAPTool.delegate = self;
//    self.dataArr = @[
//        @"1",
//        @"com.18yuan",
//        @"com.30yuan"].mutableCopy;
//    //向苹果询问哪些商品能够购买
//    [IAPTool requestProductsWithProductArray:self.dataArr];
}


- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if([self.navigationController respondsToSelector:@selector(interactivePopGestureRecognizer)]) {
        self.navigationController.interactivePopGestureRecognizer.enabled = NO;
    }
    
    self.fd_interactivePopDisabled = YES;

}

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    
    if([self.navigationController respondsToSelector:@selector(interactivePopGestureRecognizer)]) {
        self.navigationController.interactivePopGestureRecognizer.enabled = YES;
    }
    
    self.fd_interactivePopDisabled = NO;

}

- (void)getWalletRequest{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            weakSelf.coin = [response.data[@"coin"] integerValue];
            weakSelf.webpay = [response.data[@"webpay"] boolValue];
        }
        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView reloadData];
    }];
    
}


-(void)rightActionClick{
    
    UIViewController *vc = [NSClassFromString(@"EMOWalletDetailVC") new];
    [self.navigationController pushViewController:vc animated:YES];
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOMainWalletListCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMainWalletListCell" forIndexPath:indexPath];
    
    cell.priceLab.text = IntToString(self.coin);
    
    cell.delegate = self;
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

//IAP工具已获得可购买的商品
-(void)IAPToolGotProducts:(NSMutableArray *)products {
    NSLog(@"GotProducts:%@",products);
    if (products.count > 0) {
        self.isOK = YES;
    }
}

//支付失败/取消
-(void)IAPToolCanceldWithProductID:(NSString *)productID {
    NSLog(@"canceld:%@",productID);
    [EMOHUDManager.shareInstance showError:@"购买失败"];
}

//支付成功了，并开始向苹果服务器进行验证（若CheckAfterPay为NO，则不会经过此步骤）
-(void)IAPToolBeginCheckingdWithProductID:(NSString *)productID {
    [EMOHUDManager.shareInstance hide];
    NSLog(@"BeginChecking:%@",productID);
    [EMOHUDManager.shareInstance showSuccess:@"购买成功，正在验证购买"];
}

//商品被重复验证了
-(void)IAPToolCheckRedundantWithProductID:(NSString *)productID {
    NSLog(@"CheckRedundant:%@",productID);
    [EMOHUDManager.shareInstance showError:@"重复验证了"];
}

//商品完全购买成功且验证成功了。（若CheckAfterPay为NO，则会在购买成功后直接触发此方法）
-(void)IAPToolBoughtProductSuccessedWithProductID:(SKPaymentTransaction *)transaction andInfo:(NSDictionary *)infoDic encodeStr:(NSString *)encodeStr {
//    NSLog(@"BoughtSuccessed:\n%@\n --- %@\n --- %@",transaction.transactionIdentifier , encodeStr , transaction.payment.productIdentifier);
//    NSLog(@"successedInfo:%@",[infoDic mj_JSONString]);
    [EMOHUDManager.shareInstance showSuccess:@"购买成功！"];
    
    [self applePayTransactionRequest:transaction.transactionIdentifier receipt:[self encodeToPercentEscapeString:encodeStr]];

    
}

- (NSString *)encodeToPercentEscapeString:(NSString *)input
{
    NSString *outputStr = (NSString *)
    CFBridgingRelease(CFURLCreateStringByAddingPercentEscapes(kCFAllocatorDefault,
                                                              (CFStringRef)input,
                                                              NULL,
                                                              (CFStringRef)@":/?#[]@!$ &'()*+,;=<>%{}|^~` ",
                                                              kCFStringEncodingUTF8));
    return outputStr;
}

//商品购买成功了，但向苹果服务器验证失败了
//2种可能：
//1，设备越狱了，使用了插件，在虚假购买。
//2，验证的时候网络突然中断了。（一般极少出现，因为购买的时候是需要网络的）
-(void)IAPToolCheckFailedWithProductID:(NSString *)productID andInfo:(NSData *)infoData {
    NSLog(@"CheckFailed:%@",productID);
    [EMOHUDManager.shareInstance showError:@"验证失败了"];
}

//内购系统错误了
-(void)IAPToolSysWrong {
    [EMOHUDManager.shareInstance showError:@"内购系统出错"];
}




- (void)_tableviewSelect:(id)view index:(NSInteger)index{
    

    if (!self.isOK) {
        HUD(@"服务异常，请稍后");
        return;
    }

    NSArray *prices = @[@(6),@(18),@(30)];
    NSInteger price = [prices[index] integerValue];


    [EMONetWork emo_post:api_apple_create_order param:@{@"pay_type":@"8",@"money":@(price)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            self.order_no = response.data[@"order_no"];

            [EMOHUDManager.shareInstance showProgress:@"正在购买..."];

            [[EMOPurchaseTool defaultTool]buyProduct:self.dataArr[index]];
        }
    }];

}

- (void)applePayTransactionRequest:(NSString *)transaction_id receipt:(NSString *)receipt{
    
    NSDictionary *dict = @{@"order_no":self.order_no,@"transaction_id":transaction_id,@"receipt":receipt,@"debug":@(0)};
    
    WS(weakSelf);
    [EMONetWork emo_post:api_apple_pay_transaction param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            HUD(@"购买成功");
            
            [weakSelf getWalletRequest];
            
        }
    }];
    
}


@end
