//
//  EMOChatToolView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/5.
//

#import "EMOChatToolView.h"

@implementation EMOChatToolView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        
        self.backgroundColor = RGBS(0xffffff, 0.01);
        self.mainView.backgroundColor = FCOLOR(@"#ffffff");
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(115 + kSafeBottomSpace);
            make.height.mas_equalTo(115 + kSafeBottomSpace);
        }];
        
        NSArray *images = @[@"照片",@"电话",@"礼物",@"转账"];
        NSArray *titles = @[@"照片",@"电话",@"礼物",@"转账"];
        for (int i=0; i<titles.count; i++) {
            
            UIButton *button = [UIButton creatNormalButton:FCOLOR(@"#141414") contentAlig:0 font:PFSCMedium(12) title:titles[i]];
            [button setImage:IMAGE(images[i]) forState:0];
            button.tag = i;
            [button addTarget:self action:@selector(buttonClickAction:) forControlEvents:UIControlEventTouchUpInside];
            [self.mainView addSubview:button];
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.size.mas_equalTo (SIZE(KSCREEN_W/4, 105));
                make.left.mas_equalTo( i*(KSCREEN_W/4));
                make.top.mas_equalTo(10);
            }];
            
            [button layoutButtonWithEdgeInsetsStyle:MKButtonEdgeInsetsStyleTop imageTitleSpace:8];
        }
        
        [self layoutIfNeeded];

    }
    return self;
}

- (void)buttonClickAction:(UIButton *)sender{
    
    if (self.buttonClickActionBlock) {
        self.buttonClickActionBlock(sender.titleLabel.text);
    }
    
    [self closeView];
}


@end
