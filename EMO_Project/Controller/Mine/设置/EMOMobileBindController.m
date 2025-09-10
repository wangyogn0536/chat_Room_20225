//
//  EMOMobileBindController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOMobileBindController.h"

#import "EMOImageVerificationView.h"


@interface EMOMobileBindController ()

@property (weak, nonatomic) IBOutlet UITextField *mobileTF;
@property (weak, nonatomic) IBOutlet UITextField *codeTF;
@property (weak, nonatomic) IBOutlet UIButton *codeBtn;
@property (weak, nonatomic) IBOutlet UIButton *saveBtn;

@property (weak, nonatomic) IBOutlet UIView *view_1;
@property (weak, nonatomic) IBOutlet UIView *view_2;
@property (weak, nonatomic) IBOutlet UILabel *phoneLab;


@end

@implementation EMOMobileBindController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.view.backgroundColor = FCOLOR(@"#F7F7F7");
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"手机绑定";
    

    self.view_2.backgroundColor = FCOLOR(@"#F7F7F7");

    if (self.is_mobile) {
        self.view_1.hidden = YES;
        self.view_2.hidden = NO;
        self.saveBtn.hidden = YES;

    }else{
        self.view_1.hidden = NO;
        self.view_2.hidden = YES;
        self.saveBtn.hidden = NO;

    }
    
    self.phoneLab.text = [self.mobile safePhone];
}

- (IBAction)codeAction:(id)sender {
    
    if (self.mobileTF.text.length != 11) {
        
        HUD(@"请正确输入你的手机号");
        return;
    }
    [self.view endEditing:YES];
    [EMOHUDManager.shareInstance show];
    
    NSDictionary *dict = @{@"mobile":self.mobileTF.text,};
    WS(weakSelf);
    [EMONetWork emo_post:api_send_code param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            HUD(@"验证码已发送");

            weakSelf.codeBtn.userInteractionEnabled = NO;

            [EMOCommenMethods countDownWithAllSecond:60 perSecond:^(NSInteger second) {
                [weakSelf.codeBtn setTitle:FORMAT(@"%zds",second) forState:0];
            } end:^{
                weakSelf.codeBtn.userInteractionEnabled = YES;
                [weakSelf.codeBtn setTitle:@"获取验证码" forState:0];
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
}

- (IBAction)saveAction:(UIButton *)sender {
    if (self.mobileTF.text.length != 11) {
        
        HUD(@"请正确输入你的手机号");
        return;
    }
    
    if (self.codeTF.text.length == 0) {
        
        HUD(@"请正确输入验证码");
        return;
    }
    WS(weakSelf);
    [EMONetWork emo_post:api_user_bind_phone param:@{@"mobile":_mobileTF.text,@"code":_codeTF.text} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            [weakSelf.navigationController popViewControllerAnimated:YES];
        }
        HUD(@"操作成功");
    }];
    
}

@end
