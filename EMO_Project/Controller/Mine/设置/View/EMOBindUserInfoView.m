//
//  EMOBindUserInfoView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOBindUserInfoView.h"
#import "EMOCharmWithdrawalVC.h"


@interface EMOBindUserInfoView ()

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * wechatBtn;
@property (nonatomic, strong) UIButton   * aliBtn;


@end

@implementation EMOBindUserInfoView

//217
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = UIColor.clearColor;
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(217 + kTabBottomHeight);
            make.height.mas_equalTo(217 + kTabBottomHeight);
        }];
        
        UIView *view = [UIView new];
        view.backgroundColor = [UIColor whiteColor];
        view.yy_radius = 16;
        [self.mainView addSubview:view];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.height.mas_equalTo(145);
            make.left.mas_equalTo(8);
            make.right.mas_equalTo(-8);
        }];
        
        UILabel *titleLab = [UILabel labelWithText:@"操作选项" font:PFSCMedium(12) textColor:@"#929292" textAlignment:NSTextAlignmentCenter];
        [view addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(32);
        }];
        
        
        NSArray *imgArr = @[IMAGE(@"EMO_mine_72")];
//        NSArray *imgArr = @[IMAGE(@"EMO_mine_71"),IMAGE(@"EMO_mine_72")];
        for (int i=0; i<1; i++) {
            
            UIImageView *imgView = [[UIImageView alloc]initWithImage:imgArr[i]];
            [view addSubview:imgView];
            
//            UILabel *nameLab = [UILabel labelWithText:i==0?@"绑定微信":@"绑定支付宝" font:PFSCMedium(15) textColor:@"#141414" textAlignment:0];
            UILabel *nameLab = [UILabel labelWithText:@"绑定支付宝" font:PFSCMedium(15) textColor:@"#141414" textAlignment:0];
            [view addSubview:nameLab];
            
            UIButton *button = [UIButton buttonWithImage:@"EMO_mine_74"];
            [button setImage:IMAGE(@"EMO_mine_73") forState:UIControlStateSelected];
            button.tag = i;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [view addSubview:button];
            if (i==0) {
                _aliBtn = button;
            }else{

                _wechatBtn = button;
            }
            
            [nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.mas_equalTo(60);
                make.height.mas_equalTo(54);
                make.top.mas_equalTo(37+ i*54);
            }];
            
            [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.size.mas_equalTo(SIZE(25, 25));
                make.left.mas_equalTo(26);
                make.centerY.mas_equalTo(nameLab);
            }];
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.right.mas_equalTo(-18);
                make.centerY.mas_equalTo(nameLab);
            }];
            
        }
        
        UIButton *sender = [UIButton creatNormalButton:FCOLOR(@"#141414") contentAlig:0 font:PFSCMedium(16) title:@"取消"];
        sender.backgroundColor = UIColor.whiteColor;
        [sender addTarget:self action:@selector(cancelAction) forControlEvents:UIControlEventTouchUpInside];
        sender.yy_radius = 16;
        [self.mainView addSubview:sender];
        
        [sender mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(view.mas_bottom).offset(8);
            make.height.mas_equalTo(54);
            make.left.mas_equalTo(8);
            make.right.mas_equalTo(-8);
        }];
        
        [self layoutIfNeeded];
    }
    return self;
}


- (void)cancelAction{
    [self closeView];
}

- (void)buttonAction:(UIButton *)sender{
    if (sender.tag == 1) {
        
        [ShareSDK authorize:SSDKPlatformTypeWechat settings:@{} onStateChanged:^(SSDKResponseState state, SSDKUser *user, NSError *error) {
                            
            if (state == SSDKResponseStateSuccess) {
                    
                NSString *nickName = KIFISNULL(user.nickname);
                NSString *openid = user.credential.rawData[@"openid"];

                NSDictionary *dict = @{
                    @"nickName":nickName,
                    @"openid":openid
                };
                
                EMO_NOTIFICATION_OBJ(EMOCharmWithdrawalVC.class, EMOActionEventWechatLogin, dict);

            }

        }];

        
    }else{
        
        UIViewController *vc = [NSClassFromString(@"EMOBindAliController") new];
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }
    [self closeView];
}


- (void)setAccountModel:(EMOAccountBindModel *)accountModel{
    
    _accountModel = accountModel;
    
    _wechatBtn.selected = accountModel.is_tx_weixin;
    _aliBtn.selected    = accountModel.is_tx_alipay;
    
    
}

@end
