//
//  EMORoomDownTimeView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/28.
//

#import "EMORoomDownTimeView.h"

@implementation EMORoomDownTimeView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        self.backgroundColor = UIColor.whiteColor;
        self.yy_radius = 10;
        
        UILabel *titleLab = [UILabel labelWithText:@"设置时间" font:PFSCMedium(16) textColor:@"#000000" textAlignment:NSTextAlignmentCenter];
        [self addSubview:titleLab];
        
        UIButton *cancelBtn = [UIButton creatNormalButton:FCOLOR(@"#3A3A3A") contentAlig:0 font:PFSCBold(14) title:@"取消"];
        [self addSubview:cancelBtn];
        
        UIButton *submitBtn = [UIButton creatNormalButton:FCOLOR(@"#ffffff") contentAlig:0 font:PFSCBold(14) title:@"开启"];
        submitBtn.backgroundColor = FCOLOR(@"#8886FF");
        submitBtn.yy_radius = 17;
        [self addSubview:submitBtn];
        
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(15);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(16);
        }];
        
        [cancelBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(80, 34));
            make.left.mas_equalTo(20);
            make.bottom.mas_equalTo(-15);
        }];
        
        [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(80, 34));
            make.right.mas_equalTo(-20);
            make.bottom.mas_equalTo(-15);
        }];

        

        
        
    }
    return self;
}


@end
