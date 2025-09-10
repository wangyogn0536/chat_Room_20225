//
//  EMOCharmCalueVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/23.
//

#import "EMOCharmCalueVC.h"

@interface EMOCharmCalueVC ()
@property (weak, nonatomic) IBOutlet UILabel *valueLab;
@property (weak, nonatomic) IBOutlet UIView *view_2;

@end

@implementation EMOCharmCalueVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"我的魅力值";
    UIButton *rightBtn= [UIButton creatNormalButton:FCOLOR(@"#8886FF") contentAlig:0 font:PFSCBold(14) title:@"明细"];
    [rightBtn addTarget:self action:@selector(rightActionClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:rightBtn];

//    _view_2.hidden = YES;
}


- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self getWalletRequest];
}

- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.valueLab.text = FORMAT(@"%.2f",[response.data[@"diamond"] floatValue]);
        }
    }];
    
}

-(void)rightActionClick{
    
    UIViewController *vc = [NSClassFromString(@"EMOCharmController") new];
    [self.navigationController pushViewController:vc animated:YES];
    
}


- (IBAction)buttonAction:(UIButton *)sender {
    
    if (sender.tag == 0) {
        
        UIViewController *vc = [NSClassFromString(@"EMOCharmExchangeVC") new];
        [self.navigationController pushViewController:vc animated:YES];
        
    }else{
        
        UIViewController *vc = [NSClassFromString(@"EMOCharmWithdrawalVC") new];
        [self.navigationController pushViewController:vc animated:YES];
    }
    
}


@end
