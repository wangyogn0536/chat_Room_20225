//
//  EMOMobileLoginVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOMobileLoginVC.h"
#import "EMOBindUserInfoVC.h"
#import "EMOAgreementOneView.h"

#import "AnimatedImagesView.h"

#import "EMOImageVerificationView.h"

@interface EMOMobileLoginVC ()<AnimatedImagesViewDelegate>

@property (nonatomic, strong) AnimatedImagesView* animatedImagesView;



/* 手机号 **/
@property (nonatomic, strong) UITextField   * mobileTF;
/* 验证码 **/
@property (nonatomic, strong) UITextField   * codeTF;
/* 验证码按钮 **/
@property (nonatomic, strong) UIButton   * codeBtn;

@property (nonatomic, strong) UIButton   * secretBtn;


@property (nonatomic, strong) UIButton   * forgetBtn;

@property (nonatomic, strong) UIButton   * codeLoginBtn;


@property (nonatomic, strong) UIButton   * subBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMOAgreementOneView   * agreeOneView;

@end

@implementation EMOMobileLoginVC


- (void)backBtnClick{
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
//        
//    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"loginbk")];
//    imgView.contentMode = 0;
//    [self.view addSubview:imgView];
    
    //    添加动态图
    self.animatedImagesView = [[AnimatedImagesView alloc] initWithFrame:CGRectMake(0, 0, self.view.bounds.size.width, self.view.bounds.size.height)];
    [self.view addSubview:self.animatedImagesView];
    self.animatedImagesView.delegate = self;

    
    UIButton* backBtn= [UIButton buttonWithType:UIButtonTypeCustom];
    backBtn.contentEdgeInsets = UIEdgeInsetsMake(0, -20, 0, 0);
    [backBtn setImage:[UIImage imageNamed:@"EMO_nav_back"] forState:UIControlStateNormal];
    [backBtn addTarget:self action:@selector(backBtnClick) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:backBtn];

    
    UIImageView *logoView = [[UIImageView alloc]initWithImage:IMAGE(@"yanzhengmadenglu_1")];
    [self.view addSubview:logoView];
    NSLog(@"self.vcType  === %ld",(long)self.vcType );
    if (self.vcType == 0) {
        logoView.image = [UIImage imageNamed:@"yanzhengmadenglu_1"];
    }else{
        logoView.image = [UIImage imageNamed:@"mimadenglu_1"];

    }
    
    UIImageView *mobileView = [[UIImageView alloc] initWithImage:IMAGE(@"textBK")];
    mobileView.userInteractionEnabled=YES;
//    mobileView.backgroundColor = UIColor.redColor;
    [self.view addSubview:mobileView];
    
    UIImageView *codeView = [[UIImageView alloc] initWithImage:IMAGE(@"textBK")];
    codeView.userInteractionEnabled=YES;
    [self.view addSubview:codeView];
        
    UITextField *mTF = [[UITextField alloc]init];
    mTF.attributedPlaceholder = [NSString attributed:@"请输入手机号码" color:FCOLOR(@"#B3B3B3") font:PFSCRegular(14)];
    mTF.font = PFSCMedium(16);
    mTF.keyboardType = UIKeyboardTypeNumberPad;
    mTF.textColor = FCOLOR(@"#000000");
    [mTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];

    [mobileView addSubview:mTF];
    _mobileTF = mTF;
    
    UITextField *cTF = [[UITextField alloc]init];
    cTF.attributedPlaceholder = [NSString attributed:self.vcType==0?@"请输入验证码":@"请输入密码" color:FCOLOR(@"#B3B3B3") font:PFSCRegular(14)];
    cTF.font = PFSCMedium(16);
    cTF.keyboardType = self.vcType==1?UIKeyboardTypeDefault:UIKeyboardTypeNumberPad;
    cTF.textColor = FCOLOR(@"#000000");
    [cTF addTarget:self action:@selector(textFieldDidChange:) forControlEvents:UIControlEventEditingChanged];

    [codeView addSubview:cTF];
    _codeTF = cTF;

    UIButton *cBtn = [UIButton creatNormalButton:FCOLOR(@"#32C5FF") contentAlig:0 font:PFSCRegular(12) title:@"获取验证码"];
    [cBtn addTarget:self action:@selector(codeAction:) forControlEvents:UIControlEventTouchUpInside];
    [codeView addSubview:cBtn];
    _codeBtn = cBtn;
    
    UIButton *sBtn = [UIButton buttonWithImage:@"EMO_login_btn_9"];
    [sBtn setImage:IMAGE(@"EMO_login_btn_10") forState:UIControlStateSelected];
    [sBtn addTarget:self action:@selector(secretAction:) forControlEvents:UIControlEventTouchUpInside];
    [codeView addSubview:sBtn];
    _secretBtn=sBtn;
    
    [self.view addSubview:self.forgetBtn];

//    [contentView addSubview:self.codeLoginBtn];
    
//    UIButton *submitBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(17) title:@"手机号登录"];
//    submitBtn.backgroundColor = FCOLOR(@"#916BFE");
    
    UIButton *submitBtn = [UIButton buttonWithImage:@"loginBtnBk"];

//    submitBtn.enabled=NO;
//    submitBtn.alpha=.6;

    [submitBtn addTarget:self action:@selector(submitAction) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:submitBtn];
    _subBtn=submitBtn;
//    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.top.right.bottom.mas_equalTo(0);
//    }];
    
    
    [backBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kStatusBarHeight);
        make.size.mas_equalTo(SIZE(44, 44));
        make.left.mas_equalTo(10);
    }];

    [logoView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.left.right.mas_equalTo(0);
//        make.size.mas_equalTo(SIZE(100, 50));
//        make.centerX.mas_equalTo(0);
    }];

    [mobileView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(240);
        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(49);
    }];
    mobileView.yy_radius = 24.5;
    mobileView.yy_borderWidth = 1;
    mobileView.yy_borderColor = [UIColor colorWithHexString:@"#000000" alpha:0.04];

    [codeView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(mobileView.mas_bottom).offset(24);
        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(49);
    }];
    codeView.yy_radius = 24.5;
    codeView.yy_borderWidth = 1;
    codeView.yy_borderColor = [UIColor colorWithHexString:@"#000000" alpha:0.04];
    
    [mTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.mas_equalTo(0);
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
    }];
    
    [cBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-10);
        make.centerY.mas_equalTo(0);
        make.size.mas_equalTo(SIZE(87, 34));
    }];
    cBtn.yy_radius = 17;

    [sBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.top.bottom.mas_equalTo(0);
        make.width.mas_equalTo(87);
    }];
    [cBtn setHidden:self.vcType];
    [sBtn setHidden:!self.vcType];

    [cTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.bottom.mas_equalTo(0);
        make.right.mas_equalTo(cBtn.mas_left).offset(-10);
    }];
    
    [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(codeView.mas_bottom).offset(15);

        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(39);
    }];

    [self.forgetBtn setHidden:self.vcType==1?NO:YES];

    [self.forgetBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(submitBtn.mas_bottom).offset(15);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(30);
    }];
}

- (void)setVcType:(NSInteger)vcType
{
    _vcType=vcType;
}
-(void)secretAction:(UIButton *)sender
{
    if (sender.selected) {
        
        self.codeTF.secureTextEntry = YES;
        
    }else{
        
        self.codeTF.secureTextEntry = NO;
        
    }
    sender.selected = !sender.selected;

}
// 发送验证码
- (void)codeAction:(UIButton *)sender{
        
    if (_mobileTF.text.length != 11) {
        HUD(@"请输入正确的手机号码");
        return;
    }
    
    NSDictionary *dict = @{@"mobile":self.mobileTF.text};
    WS(weakSelf);
    [EMONetWork emo_post:api_send_code param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {

            sender.userInteractionEnabled = NO;

            [weakSelf.codeTF becomeFirstResponder];
            [EMOCommenMethods countDownWithAllSecond:60 perSecond:^(NSInteger second) {
                [sender setTitle:FORMAT(@"%zds",second) forState:0];
            } end:^{
                sender.userInteractionEnabled = YES;
                [sender setTitle:@"获取验证码" forState:0];
            }];
        }
        HUD(@"验证码已发送");
    }];
}

// 登录
- (void)submitAction{
    
    if (_mobileTF.text.length != 11) {
        HUD(@"请输入正确的手机号码");
        return;
    }
    
    if (_codeTF.text.length == 0) {
        if (self.vcType==1)
        {
            HUD(@"请输入验证码");
        }else
        {
            HUD(@"请输入密码");
        }
        return;
    }
    
    NSDictionary *dict = @{
        
        @"type":self.vcType==1?@"account":@"mobile",
        @"mobile":self.mobileTF.text,
        self.vcType==1?@"password":@"code":self.codeTF.text};
    
    [self loginAction:dict];
    
}

- (void)loginAction:(id)dict{
    
    [self.view endEditing:YES];
    
    [EMOHUDManager.shareInstance show];
    
//    [self timesUpdate];
    WS(weakSelf);
    [EMONetWork emo_post:api_login param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            EMOAccountModel *user = [EMOAccountModel mj_objectWithKeyValues:response.data];
            user.emoReceverStatus=YES;
            user.info = user.user_info;
            [EMOAccountModel saveUerInfo:[user mj_keyValues]];
            
            [EMOAccountModel getUserInfo];

            [Bugly setUserIdentifier:IntToString(user.user_id)];

            [[EMOIMSDKManager shared] initRYIMSDK];

            [EMOIMSDKManager.shared loginIMSDK:^{
                NSLog(@"登录 IM SDK 成功");

            } fail:^{
                NSLog(@"登录 IM SDK 失败");
                HUD(@"登陆失败，请稍后重试");
                
            }];
            if (user.is_new) { // 新用户

                EMOBindUserInfoVC *vc = EMOBindUserInfoVC.new;
                vc.model = user.user_info;
                [weakSelf.navigationController pushViewController:vc animated:YES];
            }else{
  
                [AppDelegate switchRootViewController:@"EMOTabbarController"];
                
            }


        }
        
        [EMOHUDManager.shareInstance hide];
    }];
}

- (void)forgetPasswordAction{
    
    UIViewController *vc = [NSClassFromString(@"EMOForgetPasswardVC") new];
    [self.navigationController pushViewController:vc animated:YES];
    
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
}
- (void)viewWillAppear:(BOOL)animated{
    
    self.fd_prefersNavigationBarHidden = YES;
    [self.navigationController setNavigationBarHidden:YES];
    [self.animatedImagesView startAnimating];
}

- (void)viewWillDisappear:(BOOL)animated{
    [self.animatedImagesView stopAnimating];
}


#pragma mark AnimatedImagesViewDelegate

- (NSUInteger)animatedImagesNumberOfImages:(AnimatedImagesView*)animatedImagesView
{
    return 2;
}

- (UIImage*)animatedImagesView:(AnimatedImagesView*)animatedImagesView imageAtIndex:(NSUInteger)index
{
    return [UIImage imageNamed:@"loginbk"];
}



- (EMOAgreementOneView *)agreeOneView{
    if (!_agreeOneView) {
        _agreeOneView = [[EMOAgreementOneView alloc]initWithFrame:FRAME((KSCREEN_W-300)/2, (KSCREEN_H-450)/2, 300, 450)];
    }
    return _agreeOneView;
}
- (UIButton *)forgetBtn
{
    if (!_forgetBtn)
    {
        _forgetBtn= [UIButton creatNormalButton:FCOLOR(@"#00C02E") contentAlig:0 font:PFSCRegular(12) title:@"忘记密码"];
        [_forgetBtn addTarget:self action:@selector(forgetPasswordAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _forgetBtn;
}

- (void)textFieldDidChange:(UITextField *)textField{

    BOOL isShow = NO;
    if (_mobileTF.text.length > 0 && _codeTF.text.length > 0 ) {
        isShow = YES;
    }
}

@end
