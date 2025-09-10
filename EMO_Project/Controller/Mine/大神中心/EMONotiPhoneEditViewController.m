//
//  EMONotiPhoneEditViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMONotiPhoneEditViewController.h"

#import "EMOImageVerificationView.h"


@interface EMONotiPhoneEditViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic,strong)UIImageView * tipImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UITextField * phoneTextF;

@property(nonatomic,strong)UITextField * codeTextF;

@property(nonatomic,strong)UIButton * commitBtn;

@end

@implementation EMONotiPhoneEditViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];
}
-(void)initUI
{
    self.title=@"更换通知手机号";
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");

    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(19, 0, kSafeBottomSpace, 0));

    [self.scrollView addSubview:self.tipImgView];
    [self.scrollView addSubview:self.titleLab];
    [self.scrollView addSubview:self.contentLab];
    
    self.tipImgView.sd_layout
    .topSpaceToView(self.scrollView, 46)
    .centerXEqualToView(self.scrollView)
    .widthIs(158)
    .heightIs(155);

    self.titleLab.sd_layout
    .leftSpaceToView(self.scrollView, 20)
    .rightSpaceToView(self.scrollView, 20)
    .topSpaceToView(self.tipImgView, 74)
    .autoHeightRatio(0);

    self.contentLab.sd_layout
    .leftSpaceToView(self.scrollView, 20)
    .rightSpaceToView(self.scrollView, 20)
    .topSpaceToView(self.titleLab, 15)
    .autoHeightRatio(0);
    [self.titleLab setMaxNumberOfLinesToShow:0];
    [self.contentLab setMaxNumberOfLinesToShow:0];

    UIView *phoneView =[UIView new];
    phoneView.backgroundColor=FCOLOR(@"#F5F6F8");
    [self.scrollView addSubview:phoneView];

    [phoneView addSubview:self.phoneTextF];
    
    phoneView.sd_layout
    .leftSpaceToView(self.scrollView, 20)
    .rightSpaceToView(self.scrollView, 20)
    .topSpaceToView(self.contentLab, 20)
    .heightIs(43);
    phoneView.circle=YES;
    
    self.phoneTextF.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 15, 0, 25));
    
    UIView *codeView =[UIView new];
    codeView.backgroundColor=FCOLOR(@"#F5F6F8");
    [self.scrollView addSubview:codeView];

    [codeView addSubview:self.codeTextF];
    
    UIButton *cBtn = [UIButton creatNormalButton:FCOLOR(@"#916BFE") contentAlig:0 font:PFSCRegular(12) title:@"获取验证码"];
    [cBtn addTarget:self action:@selector(codeAction:) forControlEvents:UIControlEventTouchUpInside];
    [codeView addSubview:cBtn];

    
    codeView.sd_layout
    .leftSpaceToView(self.scrollView, 20)
    .rightSpaceToView(self.scrollView, 20)
    .topSpaceToView(phoneView, 12)
    .heightIs(43);
    
    codeView.circle=YES;
    
    cBtn.sd_layout
    .rightSpaceToView(codeView, 15)
    .centerYEqualToView(codeView)
    .widthIs(70)
    .heightIs(30);
    

    self.codeTextF.sd_layout
    .leftSpaceToView(codeView, 15)
    .rightSpaceToView(cBtn, 10)
    .centerYEqualToView(codeView)
    .heightIs(30);

    [self.scrollView addSubview:self.commitBtn];

    self.commitBtn.sd_layout
    .leftSpaceToView(self.scrollView, 15)
    .rightSpaceToView(self.scrollView, 15)
    .topSpaceToView(codeView, 40)
    .heightIs(44);
    
    self.commitBtn.circle=YES;
    

    [self.scrollView setupAutoContentSizeWithBottomView:self.commitBtn bottomMargin:20];
}

-(void)changePhoneAction
{
    if (self.phoneTextF.text.length != 11) {
        HUD(@"请输入正确的手机号码");
        return;
    }
    
    NSDictionary *dict = @{@"mobile":self.phoneTextF.text,@"captcha":self.codeTextF.text};

    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_post:api_verify_edit_notify_mobile param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc)
        {
            HUD(@"修改成功");
            [weakSelf backBtnClick];
        }
        [[EMOHUDManager shareInstance] hide];

    }];

}
// 发送验证码
- (void)codeAction:(UIButton *)sender{
    
    [self.view endEditing:YES];
    if (self.phoneTextF.text.length != 11) {
        HUD(@"请输入正确的手机号码");
        return;
    }
    [EMOHUDManager.shareInstance show];
    
    NSDictionary *dict = @{@"mobile":self.phoneTextF.text};
    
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

- (void)setPhoneStr:(NSString *)phoneStr
{
    if (!KStringIsNull(phoneStr))
    {
        NSString *replacStr = [phoneStr stringByReplacingCharactersInRange:NSMakeRange(3, 4) withString:@"****"];
        self.contentLab.text=FORMAT(@"当前手机号%@，如需更改绑定号码，请完成验证",replacStr);
    }else
    {
        self.contentLab.text=@"";
    }
}


#pragma mark lazy
- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
        _scrollView.backgroundColor=WhiteColor;
    }
    return _scrollView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(16) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"请输入想使用的手机号";
    }
    return _titleLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}


- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        [_tipImgView setImage:IMAGE(@"IPC")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFill;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}

- (UITextField *)phoneTextF
{
    if (!_phoneTextF) {
        _phoneTextF = [[UITextField alloc]init];
        _phoneTextF.attributedPlaceholder = [NSString attributed:@"请输入手机号码" color:FCOLOR(@"#999999") font:PFSCRegular(14)];
        _phoneTextF.font = PFSCRegular(15);
        _phoneTextF.keyboardType = UIKeyboardTypeNumberPad;
        _phoneTextF.textColor = FCOLOR(@"#333333");
    }
    return _phoneTextF;

}
- (UITextField *)codeTextF
{
    if (!_codeTextF) {
        _codeTextF = [[UITextField alloc]init];
        _codeTextF.attributedPlaceholder = [NSString attributed:@"请输入验证码" color:FCOLOR(@"#999999") font:PFSCRegular(14)];
        _codeTextF.font = PFSCRegular(15);
        _codeTextF.keyboardType = UIKeyboardTypeNumberPad;
        _codeTextF.textColor = FCOLOR(@"#333333");
    }
    return _codeTextF;

}



- (UIButton *)commitBtn
{
    if (!_commitBtn)
    {
        _commitBtn=[UIButton buttonWithTitle:@"提交" titleColor:@"#ffffff" font:PFSCRegular(15)];
        [_commitBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_commitBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf changePhoneAction];
        }];
    }
    return _commitBtn;
}


@end
