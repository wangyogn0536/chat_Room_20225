//
//  EMOChooseLabelView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOChooseLabelView.h"

@interface EMOChooseLabelView ()

/* <#statements#> **/
@property (nonatomic, assign)  NSInteger    selectIndex;

@end

@implementation EMOChooseLabelView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#ffffff");
        self.selectIndex = -1;
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(303 + kTabBottomHeight);
            make.height.mas_equalTo(303 + kTabBottomHeight);
        }];
        
        
        for (int i=0; i<3; i++) {
            UIButton *button = [UIButton buttonWithImage:FORMAT(@"EMO_mine_%d_1",i+6)];
            [button setImage:IMAGE(FORMAT(@"EMO_mine_%d",i+6)) forState:UIControlStateSelected];
            button.tag = 100+i;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [self.mainView addSubview:button];
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.mas_equalTo(i*55 + 62 + (i*25));
                make.size.mas_equalTo(SIZE(250, 55));
                make.centerX.mas_equalTo(0);
            }];
            
        }
        
        for (int i=0; i<2; i++) {
            UIButton *button = [UIButton creatNormalButton:i==0? FCOLOR(@"#929292"):FCOLOR(@"#8886FF") contentAlig:0 font:PFSCMedium(14) title:i==0? @"取消":@"确定"];
            button.tag = i+1;
            [button addTarget:self action:@selector(buttonTopAction:) forControlEvents:UIControlEventTouchUpInside];
            [self.mainView addSubview:button];
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.mas_equalTo(10);
                make.size.mas_equalTo(SIZE(57, 44));
                if (i==0) {
                    make.left.mas_equalTo(10);
                }else{
                    make.right.mas_equalTo(-10);
                }
            }];
        }
        
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:13];
    }
    return self;
}

- (void)buttonAction:(UIButton *)sender{
    for (int i=0; i<3; i++) {
        UIButton *button = [self.mainView viewWithTag:100+i];
        button.selected = NO;
    }
    
    sender.selected = YES;
    
    self.selectIndex = sender.tag - 100;
}

- (void)buttonTopAction:(UIButton *)sender{
    
    if (sender.tag == 2 && self.selectIndex == -1) {
        return;
    }
    
    [self closeView];
    
    NSArray *titleArr = @[@"交友处CP",@"扩列找伙伴",@"开黑找朋友"];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
        
        [self.delegate _viewSelect:titleArr[self.selectIndex] index:self.selectIndex+1];
    }
}

@end
