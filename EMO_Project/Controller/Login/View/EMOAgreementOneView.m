//
//  EMOAgreementOneView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import "EMOAgreementOneView.h"
#import "EMOAgreementTwoView.h"
#import <AdSupport/AdSupport.h>
#import <AppTrackingTransparency/AppTrackingTransparency.h>

@interface EMOAgreementOneView ()

/** <#statements#>  */
@property (nonatomic, strong) EMOAgreementTwoView   * agreeTwoView;

@end

@implementation EMOAgreementOneView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        self.backgroundColor = UIColor.whiteColor;
        self.yy_radius = 10;
        
        UILabel *titleLab = [UILabel labelWithText:@"EMO《用户协议》和《隐私协议》" font:PFSCBold(16) textColor:@"#141414" textAlignment:NSTextAlignmentCenter];
        [self addSubview:titleLab];
        
        NSString *detailStr = @"欢迎来到叮当派对，我们重视与您的个人隐私及其他相关权益，特向您说明如下： \n1.为了帮助您发现有趣的朋友和内容，我们会根据您的使用习惯进行推荐。 \n2.基于您的授权，我们可能会获取您的位置等信息。 \n3.您可以灵活设置发布内容的可见范围和互动权限。 \n4.本地储存、手机状态、GPS、摄像头、麦克风、相册等敏感权限均不会默认开启，只有经过明示授权才会为实现功能或服务时使用。 \n5.您可以查询、更正、删除您的个人信息，我们也可以提供账号注销的渠道。 请充分阅读并理解《用户协议》和《隐私协议》";
        
        YYLabel *detailLab = [[YYLabel alloc]init];
        detailLab.numberOfLines = 0;
        detailLab.textColor = FCOLOR(@"#000000");
        [self addSubview:detailLab];
        
        NSMutableParagraphStyle *para = [[NSMutableParagraphStyle alloc] init];
        [para setLineSpacing:1];
        
        NSMutableDictionary *attributes = @{NSForegroundColorAttributeName: FCOLOR(@"#000000"),NSFontAttributeName:PFSCMedium(14)}.mutableCopy;
        [attributes setObject:para forKey:NSParagraphStyleAttributeName];

        NSMutableAttributedString * attribute = [[NSMutableAttributedString alloc] initWithString:detailStr attributes:attributes];

        @weakify(self);
        [attribute setTextHighlightRange:[[attribute string] rangeOfString:@"《用户协议》"]
                                      color:FCOLOR(@"#8886FF")
                            backgroundColor:[UIColor clearColor]
                                  tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect)
        {
            @strongify(self);
            [EMOAPPTool toWebController:@"用户协议" url:EMO_Agreement navi:YES];
            [self dismiss];
        }];
        
        [attribute setTextHighlightRange:[[attribute string] rangeOfString:@"《隐私协议》"]
                                      color:FCOLOR(@"#8886FF")
                            backgroundColor:[UIColor clearColor]
                                  tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect)
        {
            @strongify(self);
            [EMOAPPTool toWebController:@"隐私协议" url:EMO_Privacy navi:YES];
            [self dismiss];
            
        }];
        detailLab.attributedText = attribute;
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.right.mas_equalTo(0);
            make.height.mas_equalTo(56);
        }];

        [detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.right.mas_equalTo(-21);
            make.top.mas_equalTo(50);
            make.bottom.mas_equalTo(-60);
        }];
        
        for (int i=0; i<2; i++) {
            UIButton *button = [UIButton creatNormalButton:i==0?FCOLOR(@"#3A3A3A"):UIColor.whiteColor contentAlig:0 font:PFSCBold(14) title:i==0?@"不同意":@"同意并继续"];
            [self addSubview:button];
            button.tag = i+1;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            
            button.yy_radius = 17;
            
            if (i==0) {
                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.left.mas_equalTo(30);
                    make.bottom.mas_equalTo(-20);
                    make.size.mas_equalTo(SIZE(100, 34));
                }];
                
            }else{
                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.right.mas_equalTo(-30);
                    make.bottom.mas_equalTo(-20);
                    make.size.mas_equalTo(SIZE(100, 34));
                }];
                button.backgroundColor = FCOLOR(@"#8886FF");
            }
        }
        
    }
    return self;
}

- (EMOAgreementTwoView *)agreeTwoView{
    
    if (!_agreeTwoView) {
        _agreeTwoView = [[EMOAgreementTwoView alloc]initWithFrame:FRAME((KSCREEN_W-300)/2, (KSCREEN_H-168)/2, 300, 168)];
    }
    return _agreeTwoView;
    
}

- (void)buttonAction:(UIButton *)sender{
    
    [self dismiss];
    
    if (sender.tag == 1) {
        
        [self.agreeTwoView showInView:EMOCommenMethods.currentVC.view];
        
    }else{
        
        [EMOAPPTool setAggrement:YES];
        
        [self idfa];
        
    }
    
}

- (NSString*)idfa {
    __block NSString *idfa = @"";
    ASIdentifierManager *manager = [ASIdentifierManager sharedManager];
    if (@available(iOS 14, *)) {
        [ATTrackingManager requestTrackingAuthorizationWithCompletionHandler:^(ATTrackingManagerAuthorizationStatus status) {
            if (status == ATTrackingManagerAuthorizationStatusAuthorized) {
                idfa = [[manager advertisingIdentifier] UUIDString];
            }
        }];
    }else{
        if ([manager isAdvertisingTrackingEnabled]) {
            idfa = [[manager advertisingIdentifier] UUIDString];
        }
    }
    return idfa;
}


@end
