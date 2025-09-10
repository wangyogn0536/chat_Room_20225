//
//  EMOPasswordManagerVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOPasswordManagerVC.h"

#import "EMOImageVerificationView.h"

@interface EMOPasswordManagerVC ()
@property (weak, nonatomic) IBOutlet UITextField *codeTF;
@property (weak, nonatomic) IBOutlet UILabel *mobileLab;
@property (weak, nonatomic) IBOutlet UIButton *codeBtn;
@property (weak, nonatomic) IBOutlet UITextField *pwTF1;
@property (weak, nonatomic) IBOutlet UITextField *pwTF2;

@end

@implementation EMOPasswordManagerVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.view.backgroundColor = FCOLOR(@"#F7F7F7");
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"密码管理";
    _pwTF1.keyboardType = UIKeyboardTypeDefault;
    _pwTF2.keyboardType = UIKeyboardTypeDefault;

    _mobileLab.text = [_mobileStr safePhone];
    
//    _pwTF1.secureTextEntry = YES;
//    _pwTF2.secureTextEntry = YES;

}
- (IBAction)codeAction:(UIButton *)sender {
    
    [self.view endEditing:YES];

    [EMOHUDManager.shareInstance show];
    
    NSDictionary *dict = @{@"mobile":self.mobileStr};

    [EMONetWork emo_post:api_send_code param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            HUD(@"验证码已发送");

            sender.userInteractionEnabled = NO;

            [EMOCommenMethods countDownWithAllSecond:60 perSecond:^(NSInteger second) {
                [sender setTitle:FORMAT(@"%zds",second) forState:0];
            } end:^{
                sender.userInteractionEnabled = YES;
                [sender setTitle:@"获取验证码" forState:0];
            }];
        }

        [EMOHUDManager.shareInstance hide];
    }];

//    EMOImageVerificationView * veriView =EMOImageVerificationView.new;
//    [veriView show];
//
//    WS(weakSelf);
//    veriView.finishBlock = ^(NSString * _Nonnull codeStr, NSString * _Nonnull codeUuidStr) {
//
//    };


//    NSDictionary *dict = @{@"mobile":_mobileStr ,@"event":@"register"};
//
//    [EMONetWork emo_post:api_send_code param:dict succ:^(EMOResponse * _Nonnull response) {
//        if (response.isSucc) {
//
//            sender.userInteractionEnabled = NO;
//
//            [EMOCommenMethods countDownWithAllSecond:60 perSecond:^(NSInteger second) {
//                [sender setTitle:FORMAT(@"%zds",second) forState:0];
//            } end:^{
//                sender.userInteractionEnabled = YES;
//                [sender setTitle:@"获取验证码" forState:0];
//            }];
//        }
//
//    }];
}

- (IBAction)saveAction:(UIButton *)sender {
    
    if (_pwTF1.text.length == 0) {
        HUD(@"请输入你的密码");return;
    }
    
    if (_pwTF2.text.length == 0) {
        HUD(@"请确认新密码"); return;
    }
    
    if (![_pwTF1.text isEqualToString:_pwTF2.text]) {
        HUD(@"两次输入密码不一致"); return;
    }
    
    NSDictionary *dict = @{
        @"mobile":_mobileStr,
        @"code":_codeTF.text,
        @"password":_pwTF1.text,
        @"password_confirmation":_pwTF2.text
        
    };
    WS(weakSelf);

    [EMONetWork emo_post:api_set_password param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            HUD(@"设置密码成功");

            [weakSelf.navigationController popViewControllerAnimated:YES];
            
        }
    }];
    
    
}

@end
