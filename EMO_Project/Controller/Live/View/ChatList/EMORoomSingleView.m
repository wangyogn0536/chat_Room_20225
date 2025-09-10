//
//  EMORoomSingleView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import "EMORoomSingleView.h"
#import "IQKeyboardManager.h"

@implementation EMORoomSingleView

- (instancetype)initWithFrame:(CGRect)frame user_id:(NSString *)user_id name:(NSString *)nickName
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#ffffff");
        
        UIButton *backBtn = [UIButton buttonWithImage:@"EMO_nav_back"];
        [backBtn addTarget:self action:@selector(backAction) forControlEvents:UIControlEventTouchUpInside];
        [self.mainView addSubview:backBtn];
        
        [backBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(60, 44));
        }];
        
        UILabel *titleLab = [UILabel labelWithText:nickName font:PFSCMedium(18) textColor:@"#141414" textAlignment:NSTextAlignmentCenter];
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.left.mas_equalTo(60);
            make.right.mas_equalTo(-60);
            make.height.mas_equalTo(44);
        }];
        
        
        _user_id = user_id;
        _nickName = nickName;
                
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(360   + kTabBottomHeight);
            make.height.mas_equalTo((iPhone_6? 300 : 360) + kTabBottomHeight);
        }];
        

        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        singleChatVC.user_id = user_id;

        singleChatVC.isRoomCome = YES;

        [self.mainView addSubview:singleChatVC.view];
        [EMOCommenMethods.currentVC addChildViewController:singleChatVC];
        
        [singleChatVC.view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(44);
            make.left.right.mas_equalTo(0);
            make.bottom.mas_equalTo(-kTabBottomHeight);
        }]; 
        
        
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:10];

    }
    return self;
}

- (void)startAnimation{
    
    [super startAnimation];
    
    [[IQKeyboardManager sharedManager] setEnable:YES];
    [IQKeyboardManager.sharedManager setEnableAutoToolbar:YES];
    
}

- (void)closeView{
    [super closeView];
    
    for (UIViewController *vc in [EMOCommenMethods.currentVC childViewControllers]) {

        if ([vc isKindOfClass:EMOSingleChatVC.class]) {
            [vc removeFromParentViewController];
        }
        
    }
    
    [[IQKeyboardManager sharedManager] setEnable:NO];
    [IQKeyboardManager.sharedManager setEnableAutoToolbar:NO];
    
    [self endEditing:YES];

}

- (void)backAction{
    
    [self endEditing:YES];
    
    [self closeView];
}

@end
