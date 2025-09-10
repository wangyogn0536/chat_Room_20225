//
//  EMOBindAliController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOBindAliController.h"

@interface EMOBindAliController ()
@property (weak, nonatomic) IBOutlet UITextField *textTF1;
@property (weak, nonatomic) IBOutlet UITextField *textTF2;


@end

@implementation EMOBindAliController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"绑定支付宝";
    self.view.backgroundColor = FCOLOR(@"#F7F7F7");
    
    self.textTF1.attributedPlaceholder = [NSString attributed:@"请输入支付宝账户" color:FCOLOR(@"#C3C3C3") font:PFSCMedium(14)];
    self.textTF2.attributedPlaceholder = [NSString attributed:@"请输入支付宝姓名" color:FCOLOR(@"#C3C3C3") font:PFSCMedium(14)];

    
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    if (_textTF1.text.length == 0) {
        HUD(@"请输入支付宝账户");
        return;
    }
    
    if (_textTF2.text.length == 0) {
        HUD(@"请输入支付宝姓名");
        return;
    }

    
    NSDictionary *dict = @{@"type":@"0",@"name":_textTF2.text,@"account":_textTF1.text};
    WS(weakSelf);

    [EMONetWork emo_post:api_bind_withdrawal_info param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            [weakSelf.navigationController popViewControllerAnimated:YES];
        }
        
        HUD(@"操作成功");
    }];
    
}

- (IBAction)aggrentAction:(UIButton *)sender {
    
    if (sender.tag == 2) {
        [EMOAPPTool toWebController:@"用户协议" url:EMO_Agreement navi:YES];
    }else{
        [EMOAPPTool toWebController:@"隐私协议" url:EMO_Privacy navi:YES];
    }
    
}

@end
