//
//  EMOBindThirdInfoView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOBindThirdInfoView.h"

@interface EMOBindThirdInfoView ()

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * certificationBtn;
@property (nonatomic, strong) UIButton   * bindBtn;


@end

@implementation EMOBindThirdInfoView

//217
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = UIColor.clearColor;
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(167 + kTabBottomHeight);
            make.height.mas_equalTo(167 + kTabBottomHeight);
        }];
        
        UIView *view = [UIView new];
        view.backgroundColor = [UIColor whiteColor];
        view.yy_radius = 16;
        [self.mainView addSubview:view];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.height.mas_equalTo(95);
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
        
        
        NSArray *imgArr = @[IMAGE(@"EMO_mine_75"),IMAGE(@"EMO_mine_76")];
        
        NSArray *btnArr1 = @[@"EMO_mine_77",@"EMO_mine_80"];
        NSArray *btnArr2 = @[@"EMO_mine_79",@"EMO_mine_78"];

        for (int i=0; i<1; i++) {
            
            UIImageView *imgView = [[UIImageView alloc]initWithImage:imgArr[i]];
            [view addSubview:imgView];
            
            UILabel *nameLab = [UILabel labelWithText:i==0?@"实名认证":@"绑定手机" font:PFSCMedium(15) textColor:@"#141414" textAlignment:0];
            [view addSubview:nameLab];
            
            UIButton *button = [UIButton buttonWithImage:btnArr1[i]];
            [button setImage:IMAGE(btnArr2[i]) forState:UIControlStateSelected];
            button.tag = i;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [view addSubview:button];
            if (i==0) {
                _certificationBtn = button;
            }else{
                _bindBtn = button;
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
    
    
    if (sender.tag == 0) {
        
        if (_bindModel.is_real_name == 0 || _bindModel.is_real_name == 2) {
            UIViewController *vc = [NSClassFromString(@"EMOAuthenticationVC") new];
            [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        }else if (_bindModel.is_real_name == 1){
            
        }else{
            HUD(@"认证审核中");
        }

        
    }else{
        
        if (_bindModel.is_mobile) {
            return;
        }
        
        UIViewController *vc = [NSClassFromString(@"EMOMobileBindController") new];
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }

    [self cancelAction];

}


- (void)setBindModel:(EMOUserBindModel *)bindModel{
    _bindModel = bindModel;
    
    if (_bindModel.is_real_name == 1) {
        _certificationBtn.selected = YES;
    }else{
        _certificationBtn.selected = NO;
    }
    
    _bindBtn.selected          = bindModel.is_mobile;
    
}


@end
