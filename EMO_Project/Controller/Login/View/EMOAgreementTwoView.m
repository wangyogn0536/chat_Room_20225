//
//  EMOAgreementTwoView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import "EMOAgreementTwoView.h"

@implementation EMOAgreementTwoView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        self.backgroundColor = UIColor.whiteColor;
        self.yy_radius = 10;
        
        UILabel *titleLab = [UILabel labelWithText:@"温馨提示" font:PFSCBold(16) textColor:@"#141414" textAlignment:NSTextAlignmentCenter];
        [self addSubview:titleLab];
        
        NSString *detailStr = @"EMO将严格按照《用户协议》和《隐私协议》向您提供服务。若您不同意，我们将无法为您提供服务。";
        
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
            make.height.mas_equalTo(43);
        }];

        [detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.right.mas_equalTo(-21);
            make.top.mas_equalTo(40);
            make.bottom.mas_equalTo(-60);
        }];
        
        for (int i=0; i<2; i++) {
            UIButton *button = [UIButton creatNormalButton:i==0?FCOLOR(@"#3A3A3A"):UIColor.whiteColor contentAlig:0 font:PFSCBold(14) title:i==0?@"不同意并退出":@"同意并继续"];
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


- (void)buttonAction:(UIButton *)sender{
    
    [self dismiss];
    
    if (sender.tag == 1) {
        
        
        
    }else{
        
        [EMOAPPTool setAggrement:YES];
        
    }
    
}

@end
