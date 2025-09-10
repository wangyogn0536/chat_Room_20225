//
//  EMOFirstLoginVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOFirstLoginVC.h"
#import "EMOMobileLoginVC.h"
#import "EMOAgreementOneView.h"
#import "EMOBindUserInfoVC.h"

#import "AnimatedImagesView.h"

#import "EMOImageVerificationView.h"

@interface EMOFirstLoginVC ()<AnimatedImagesViewDelegate>

@property (nonatomic, strong) AnimatedImagesView* animatedImagesView;


@property (nonatomic, strong) UIButton   * selectBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMOAgreementOneView   * agreeOneView;

@end

@implementation EMOFirstLoginVC

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    
    if (![EMOAPPTool isAggre]) {
        [self.agreeOneView showInView:self.view];
    }
}

- (void)viewWillAppear:(BOOL)animated{
    
    self.fd_prefersNavigationBarHidden = YES;

        
    [self.navigationController setNavigationBarHidden:YES];

    [self.animatedImagesView startAnimating];
}

- (void)viewWillDisappear:(BOOL)animated{
    [self.animatedImagesView stopAnimating];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.

    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"shouyebg")];
//    imgView.contentMode = UIViewContentModeTop;
    imgView.contentMode = 0;
    [self.view addSubview:imgView];
    
    //    添加动态图
//    self.animatedImagesView = [[AnimatedImagesView alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, self.view.frame.size.height)];
//    [self.view addSubview:self.animatedImagesView];
//    self.animatedImagesView.delegate = self;

//    UIImageView *logoView = [[UIImageView alloc]initWithImage:IMAGE(@"myiconimg")];
//    [self.view addSubview:logoView];

    UIImageView *phoneView = [[UIImageView alloc]initWithImage:IMAGE(@"myphonelogin")];
    phoneView.contentMode = 2;
    phoneView.userInteractionEnabled=YES;
    [self.view addSubview:phoneView];

    
    UIImageView *pwView = [[UIImageView alloc]initWithImage:IMAGE(@"mypwlogin")];
    pwView.contentMode = 2;
    pwView.userInteractionEnabled=YES;
    [self.view addSubview:pwView];

    UIImageView *wxView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_login_btn_4")];
    wxView.contentMode = 2;
    wxView.userInteractionEnabled=YES;
    [self.view addSubview:wxView];

    WS(weakSelf);
    [phoneView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
        
        if (!weakSelf.selectBtn.selected)
        {
            HUD(@"请阅读并勾选同意《用户协议》和《隐私协议》");
            return;
        }

        EMOMobileLoginVC *vc = EMOMobileLoginVC.new;
        vc.vcType = 0;
        [weakSelf.navigationController pushViewController:vc animated:YES];
    }];
    [pwView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
        if (!weakSelf.selectBtn.selected)
        {
            HUD(@"请阅读并勾选同意《用户协议》和《隐私协议》");
            return;
        }
        EMOMobileLoginVC *vc = EMOMobileLoginVC.new;
        vc.vcType = 1;
        [weakSelf.navigationController pushViewController:vc animated:YES];
    }];
    
    [wxView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
        [weakSelf thirdButtonAction];
    }];

    
    UIButton *sBtn = [UIButton buttonWithImage:@"myselect"];
    [sBtn setImage:IMAGE(@"myselect_s") forState:UIControlStateSelected];
    [sBtn addTarget:self action:@selector(selectAction:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:sBtn];
    _selectBtn=sBtn;

    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];
//    
//    [logoView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.top.mas_equalTo(133);
//        make.size.mas_equalTo(SIZE(97, 47));
//        make.centerX.mas_equalTo(0);
//    }];

    [phoneView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-280);
        make.width.mas_equalTo(257);
        make.height.mas_equalTo(38);
        make.centerX.mas_equalTo(0);
    }];
    
    [pwView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(phoneView.mas_bottom).offset(12);
        make.width.mas_equalTo(257);
        make.height.mas_equalTo(38);
        make.centerX.mas_equalTo(0);
    }];

    
    [wxView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(pwView.mas_bottom).offset(68);
        make.size.mas_equalTo(SIZE(50, 50));
        make.centerX.mas_equalTo(0);
    }];


    
    YYLabel * protocolLab = [[YYLabel alloc]init];
    protocolLab.textAlignment = NSTextAlignmentCenter;
    protocolLab.text = @"阅读并同意《用户协议》和《隐私协议》";
    protocolLab.font = PFSCMedium(12);
    NSDictionary *attributes = @{NSForegroundColorAttributeName: FCOLOR(@"#999999")};
    NSMutableAttributedString * attribute = [[NSMutableAttributedString alloc] initWithString:protocolLab.text attributes:attributes];
    [self.view addSubview:protocolLab];
    [protocolLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-27);
        make.centerX.mas_equalTo(0);
    }];
    
    [_selectBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(protocolLab.mas_left).offset(0);
        make.centerY.mas_equalTo(protocolLab);
        make.size.mas_equalTo(SIZE(32, 32));
    }];

    
    [attribute setTextHighlightRange:[[attribute string] rangeOfString:@"《用户协议》"] color:FCOLOR(@"#FFFFFF") backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect)
    {
        [EMOAPPTool toWebController:@"用户协议" url:EMO_Agreement navi:YES];
    }];
    
    [attribute setTextHighlightRange:[[attribute string] rangeOfString:@"《隐私协议》"] color:FCOLOR(@"#FFFFFF") backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect)
    {
        [EMOAPPTool toWebController:@"隐私协议" url:EMO_Privacy navi:YES];
    }];
    protocolLab.attributedText = attribute;

        
}
-(void)selectAction:(UIButton *)sender
{
    sender.selected = !sender.selected;
}
- (void)thirdButtonAction{
    
    if (![EMOAPPTool isAggre]) {
        [self.agreeOneView showInView:self.view];
        return;
    }
    if (!_selectBtn.selected)
    {
        HUD(@"请阅读并勾选同意《用户协议》和《隐私协议》");
        return;
    }

    [EMOHUDManager.shareInstance show];
    
    [ShareSDK authorize:SSDKPlatformTypeAppleAccount settings:@{} onStateChanged:^(SSDKResponseState state, SSDKUser *user, NSError *error) {
                        
        if (state == SSDKResponseStateSuccess)
        {
            NSMutableDictionary *dict = [NSMutableDictionary dictionary];
//
//
//                NSString *access_token = user.credential.rawData[@"access_token"];
//                NSString *openid = user.credential.rawData[@"openid"];
//
//                NSString *nickName = KIFISNULL(user.nickname);
//                NSString *sex=@"1";
//                if (user.gender==1) {
//                    sex =@"2";
//                }
//                NSString *avatar = KIFISNULL(user.icon);
//                NSString *unionid = user.credential.rawData[@"unionid"];
//
//                [dict setValue:@"weixin" forKey:@"type"];
//                [dict setValue:access_token forKey:@"third_token"];
//                [dict setValue:openid forKey:@"openid"];
//
//                [dict setValue:unionid forKey:@"unionid"];
//                [dict setValue:nickName forKey:@"nickname"];
//                [dict setValue:avatar forKey:@"avatar"];
//                [dict setValue:sex forKey:@"sex"];
            [dict setValue:@"apple" forKey:@"type"];
            [dict setValue:user.uid forKey:@"openid"];
            [dict setValue:user.credential.token forKey:@"third_token"];

            [self loginAction:dict];

        }else{
            
            [EMOHUDManager.shareInstance hide];
            
        }
    }];
}


- (void)loginAction:(id)dict{
    
    [self.view endEditing:YES];
    
    if (!EMOAPPTool.isAggre) {
        [self.agreeOneView showInView:self.view];
        return;
    }
    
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
@end
