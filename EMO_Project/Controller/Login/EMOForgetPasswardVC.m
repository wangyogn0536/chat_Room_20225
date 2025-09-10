//
//  EMOForgetPasswardVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOForgetPasswardVC.h"
#import "EMOResetPassWordVC.h"

#import "EMOImageVerificationView.h"

@interface EMOForgetPasswardVC ()

/* 手机号 **/
@property (nonatomic, strong) UITextField   * mobileTF;
/* 验证码 **/
@property (nonatomic, strong) UITextField   * codeTF;
/* 验证码按钮 **/
@property (nonatomic, strong) UIButton   * codeBtn;

@property (nonatomic, strong) UIButton   * subBtn;


@end

@implementation EMOForgetPasswardVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"忘记密码";
    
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
    mTF.attributedPlaceholder = [NSString attributed:@"请输入手机号码" color:FCOLOR(@"#B6B2C4") font:PFSCMedium(14)];
    mTF.font = PFSCRegular(16);
    mTF.keyboardType = UIKeyboardTypeNumberPad;
    mTF.textColor = FCOLOR(@"#333333");
    [mTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];

    [mobileView addSubview:mTF];
    _mobileTF = mTF;
    
    UITextField *cTF = [[UITextField alloc]init];
    cTF.attributedPlaceholder = [NSString attributed:@"请输入验证码" color:FCOLOR(@"#B6B2C4") font:PFSCMedium(16)];
    cTF.font = PFSCRegular(16);
    cTF.keyboardType = UIKeyboardTypeNumberPad;
    cTF.textColor = FCOLOR(@"#333333");
    [cTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];

    [codeView addSubview:cTF];
    _codeTF = cTF;
    
    UIButton *cBtn = [UIButton creatNormalButton:FCOLOR(@"#EB6FDF") contentAlig:0 font:PFSCMedium(12) title:@"获取验证码"];
    [cBtn addTarget:self action:@selector(codeAction:) forControlEvents:UIControlEventTouchUpInside];
    [codeView addSubview:cBtn];
    _codeBtn = cBtn;
    
    UIButton *submitBtn = [UIButton buttonWithImage:@"mychangepw"];
    submitBtn.enabled=NO;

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

    
    [mTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.mas_equalTo(0);
        make.left.mas_equalTo(25);
        make.right.mas_equalTo(-25);
    }];
    
    [cBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-10);
        make.centerY.mas_equalTo(0);
        make.size.mas_equalTo(SIZE(87, 34));
    }];

    [cTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(27);
        make.top.bottom.mas_equalTo(0);
        make.right.mas_equalTo(cBtn.mas_left).offset(-10);
    }];

    [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(codeView.mas_bottom).offset(25);
        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(39);
    }];
    
}



// 发送验证码
- (void)codeAction:(UIButton *)sender{
    
    if (_mobileTF.text.length != 11) {
        HUD(@"请输入正确的手机号码");
        return;
    }
    [self.view endEditing:YES];
    
    NSDictionary *dict = @{@"mobile":self.mobileTF.text};

    [EMONetWork emo_post:api_send_code param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {

            sender.userInteractionEnabled = NO;

            [EMOCommenMethods countDownWithAllSecond:60 perSecond:^(NSInteger second) {
                [sender setTitle:FORMAT(@"%zds",second) forState:0];
            } end:^{
                sender.userInteractionEnabled = YES;
                [sender setTitle:@"获取验证码" forState:0];
            }];
        }
        HUD(@"验证码已发送");

    }];

    
//    EMOImageVerificationView * veriView =EMOImageVerificationView.new;
//    [veriView show];
//
//    WS(weakSelf);
//    veriView.finishBlock = ^(NSString * _Nonnull codeStr, NSString * _Nonnull codeUuidStr) {
//
//    };

}

// 登录
- (void)submitAction{
    
    [self.view endEditing:YES];
    
    if (_mobileTF.text.length != 11) {
        HUD(@"请您输入正确的手机号码");
        return;
    }
    
    if (_codeTF.text.length == 0) {
        HUD(@"请您输入验证码");
        return;
    }
    
    NSDictionary *dict = @{
        @"code":_codeTF.text,
        @"mobile":_mobileTF.text
    };
    WS(weakSelf);
    [EMONetWork emo_post:api_system_forget_check param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            NSInteger user_id = [response.data[@"user_id"] integerValue];
            
            EMOResetPassWordVC *vc = EMOResetPassWordVC.new;
            vc.user_id = user_id;
            [weakSelf.navigationController pushViewController:vc animated:YES];
        }
    }];
    

    
}

- (void)textFieldDidChange:(UITextField *)textField{
    
    BOOL isShow = NO;
    if (_mobileTF.text.length > 0 && _codeTF.text.length > 0 ) {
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
