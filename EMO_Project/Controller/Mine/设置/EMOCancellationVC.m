//
//  EMOCancellationVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOCancellationVC.h"

@interface EMOCancellationVC ()

@end

@implementation EMOCancellationVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"注销账号 ";
    self.view.backgroundColor = FCOLOR(@"#F7F7F7");
    
    
}


- (IBAction)buttonAction:(UIButton *)sender {
    
    NSString *titleStr = @"注销账号后系统将会删除该账号相关所有数据，包含但不限:用户授权信息(如网络权限，麦克风权限，录音权限，位置等信息)基本信息，用户等级，充值，消费数据，用户背包等，请谨慎操作，注销后若您使用该账号进行应用登录，则为全新注册账号不会继承现有数据。你确定要注销账号吗?";
    WeakSelf
    [EMOCommenMethods showAlertTitle:@"提 示" message:titleStr cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
        [weakSelf request];
    }];
    
}

- (void)request{
    
    [EMOIMSDKManager.shared receiveEnd];
    [EMONetWork emo_post:api_user_abolish param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            [AppDelegate loginOutAction];
            
            HUD(@"注销成功");
        }
    }];
    
}

@end
