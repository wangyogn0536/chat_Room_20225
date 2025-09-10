//
//  EMODetailInfoNaviView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/25.
//

#import "EMODetailInfoNaviView.h"

@interface EMODetailInfoNaviView ()


/* <#statements#> **/
@property (nonatomic, strong) UIButton   * backBtn;

@end

@implementation EMODetailInfoNaviView

- (UIButton *)rightBtn{
    if (!_rightBtn) {
        _rightBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCMedium(16) title:@""];
        [_rightBtn setImage:IMAGE(@"EMO_mine_more_white") forState:UIControlStateNormal];
        [_rightBtn setImage:IMAGE(@"EMO_mine_more_black") forState:UIControlStateSelected];

        [self addSubview:_rightBtn];
        
        [_rightBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(kStatusBarHeight);
            make.right.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(44, 44));
        }];
    }
    return _rightBtn;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.backgroundColor = UIColor.clearColor;
        
        UIButton *backBtn = [UIButton buttonWithImage:@"EMO_nav_back_white"];
        [backBtn addTarget:self action:@selector(backAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:backBtn];
        _backBtn = backBtn;
        
        _titleLab = [UILabel labelWithText:@"个性商城" font:PFSCBold(18) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        [self addSubview:_titleLab];
        
        [backBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(60, 44));
            make.top.mas_equalTo(kStatusBarHeight);
        }];
        
        [_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(kStatusBarHeight);
            make.height.mas_equalTo(44);
            make.centerX.mas_equalTo(0);
        }];
              
        [self.rightBtn setHidden:YES];
    }
    return self;
}

- (void)backAction{
    [EMOCommenMethods.currentVC.navigationController popViewControllerAnimated:YES];
}

- (void)mainTableViewDidScrollOffset:(CGFloat)offset{
    
    if (offset>kNavHeight) {
        self.backgroundColor = [UIColor whiteColor];
        _titleLab.textColor = FCOLOR(@"#141414");
        [_backBtn setImage:IMAGE(@"EMO_nav_back") forState:0];
        _rightBtn.selected=YES;

    }else{
        self.backgroundColor = UIColor.clearColor;
        _titleLab.textColor = UIColor.whiteColor;
        [_backBtn setImage:IMAGE(@"EMO_nav_back_white") forState:0];

        _rightBtn.selected=NO;
    }
    
}


@end
