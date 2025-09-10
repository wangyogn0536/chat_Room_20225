//
//  EMOResetPassWordVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOResetPassWordVC.h"
#import "EMOMobileLoginVC.h"

@interface EMOResetPassWordVC ()


@property (nonatomic, strong) UITextField   * textTF1;

@property (nonatomic, strong) UITextField   * textTF2;

@property (nonatomic, strong) UIButton   * subBtn;

@end

@implementation EMOResetPassWordVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"重置密码";

    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"myforgetbk")];
    imgView.contentMode = 2;
    [self.view addSubview:imgView];

    UIImageView *mobileView = [[UIImageView alloc] initWithImage:IMAGE(@"textBK")];
    mobileView.userInteractionEnabled=YES;
    [self.view addSubview:mobileView];
    
    UIImageView *codeView = [[UIImageView alloc] initWithImage:IMAGE(@"textBK")];
    codeView.userInteractionEnabled=YES;
    [self.view addSubview:codeView];

    UITextField *mTF = [[UITextField alloc]init];
    mTF.attributedPlaceholder = [NSString attributed:@"请输入新密码" color:FCOLOR(@"#B6B2C4") font:PFSCMedium(14)];
    mTF.font = PFSCMedium(16);
    mTF.textColor = FCOLOR(@"#333333");
    mTF.secureTextEntry = YES;

    [mobileView addSubview:mTF];
    _textTF1 = mTF;
    [_textTF1 addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
    UIButton *sBtn = [UIButton buttonWithImage:@"EMO_login_btn_9"];
    [sBtn setImage:IMAGE(@"EMO_login_btn_10") forState:UIControlStateSelected];
    [sBtn addTarget:self action:@selector(secretAction:) forControlEvents:UIControlEventTouchUpInside];
    sBtn.tag=1001;
    [mobileView addSubview:sBtn];

    
    UITextField *cTF = [[UITextField alloc]init];
    cTF.attributedPlaceholder = [NSString attributed:@"再次确认新密码" color:FCOLOR(@"#B6B2C4") font:PFSCMedium(14)];
    cTF.font = PFSCMedium(16);
    cTF.keyboardType = UIKeyboardTypeNumberPad;
    cTF.textColor = FCOLOR(@"#333333");
    cTF.secureTextEntry = YES;
    [codeView addSubview:cTF];
    _textTF2 = cTF;
    [_textTF2 addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];
        
    UIButton *sBtn1 = [UIButton buttonWithImage:@"EMO_login_btn_9"];
    [sBtn1 setImage:IMAGE(@"EMO_login_btn_10") forState:UIControlStateSelected];
    [sBtn1 addTarget:self action:@selector(secretAction:) forControlEvents:UIControlEventTouchUpInside];
    sBtn1.tag=1002;

    [codeView addSubview:sBtn1];
        
    UIButton *submitBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(17) title:@"确认修改"];
    submitBtn.backgroundColor = FCOLOR(@"#916BFE");
    submitBtn.enabled=NO;
    submitBtn.alpha=.6;
    [submitBtn addTarget:self action:@selector(submitAction) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:submitBtn];
    _subBtn=submitBtn;
    

    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];

    [mobileView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(189);
        make.left.mas_equalTo(27);
        make.right.mas_equalTo(-27);
        make.height.mas_equalTo(56);
    }];

    [codeView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(mobileView.mas_bottom).offset(5);
        make.left.mas_equalTo(27);
        make.right.mas_equalTo(-27);
        make.height.mas_equalTo(56);
    }];

    [sBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.top.bottom.mas_equalTo(0);
        make.width.mas_equalTo(87);
    }];
    
    [mTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(27);
        make.top.bottom.mas_equalTo(0);
        make.right.mas_equalTo(sBtn.mas_left).offset(-10);
    }];
    

    [sBtn1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.top.bottom.mas_equalTo(0);
        make.width.mas_equalTo(87);
    }];

    [cTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(27);
        make.top.bottom.mas_equalTo(0);
        make.right.mas_equalTo(sBtn1.mas_left).offset(-10);
    }];

    
    [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(codeView.mas_bottom).offset(25);
        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(39);
    }];


}

- (void)secretAction:(UIButton *)sender {
    
    [self.view endEditing:YES];
    
    if (sender.tag == 1001) {
        if (sender.selected) {
            _textTF1.secureTextEntry = YES;
        }else{
            _textTF1.secureTextEntry = NO;
        }
    }else{
        if (sender.selected) {
            _textTF2.secureTextEntry = YES;
        }else{
            _textTF2.secureTextEntry = NO;
        }
    }
    sender.selected = !sender.selected;
    
}

-(void)submitAction
{
    if (_textTF1.text.length < 8 || _textTF1.text.length > 16) {
        HUD(@"请设置8-16位密码");
        return;
    }
    
    if (_textTF2.text.length == 0) {
        HUD(@"请确认新密码");
        return;
    }
    
    if (![_textTF2.text isEqualToString:_textTF1.text]) {
        HUD(@"两次输入密码不一致");
        return;
    }
    
    NSDictionary *dict = @{
        @"user_id": @(self.user_id),
        @"password":_textTF1.text,
        @"password_confirmation":_textTF2.text
    };
    WS(weakSelf);
    [EMONetWork emo_post:api_system_forget_pwd param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            UIViewController *controller;
            for (UIViewController *vc in weakSelf.navigationController.viewControllers) {
                if ([vc isKindOfClass:EMOMobileLoginVC.class]) {
                    controller = vc;
                }
            }
            
            if (controller) {
                [weakSelf.navigationController popToViewController:controller animated:YES];
            }else{
                [weakSelf.navigationController popViewControllerAnimated:YES];
            }
            
            HUD(@"操作成功");
        }
    }];

}
- (void)textFieldDidChange:(UITextField *)textField{
    
    BOOL isShow = NO;
    if (_textTF1.text.length > 0 && _textTF2.text.length > 0 ) {
        isShow = YES;
    }
    if (isShow)
    {
        _subBtn.enabled=YES;
        _subBtn.alpha=1;
    }else
    {
        _subBtn.enabled=NO;
        _subBtn.alpha=.6;
    }
}

@end
