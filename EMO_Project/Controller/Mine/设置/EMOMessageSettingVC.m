//
//  EMOMessageSettingVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import "EMOMessageSettingVC.h"

@interface EMOMessageSettingVC ()

@property (weak, nonatomic) IBOutlet UISwitch *switchBtn;

@end

@implementation EMOMessageSettingVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"消息设置";
    
    WS(weakSelf);

    [EMONetWork emo_post:api_disturb_switch param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            BOOL status = [response.data[@"status"] boolValue];
            
            weakSelf.switchBtn.on = status;
            
        }
    }];
    
}

- (IBAction)switchAction:(UISwitch *)sender {
    WS(weakSelf);
    [EMONetWork emo_post:api_disturb_change param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            BOOL status = [response.data[@"status"] boolValue];
            
            weakSelf.switchBtn.on = status;
            
        }
    }];
    
    
}


@end
