//
//  EMOBaseUserDetailVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOBaseUserDetailVC.h"
#import "EMOSingleChatVC.h"

@interface EMOBaseUserDetailVC ()

@end

@implementation EMOBaseUserDetailVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    
}

- (JXPagerView *)pagingView{
    if (!_pagingView) {
        _pagingView = [[JXPagerView alloc]initWithDelegate:self];
        _pagingView.frame = FRAME(0, 0, KSCREEN_W, KSCREEN_H);
        _pagingView.mainTableView.backgroundColor = UIColor.whiteColor;
        _pagingView.pinSectionHeaderVerticalOffset = kNavHeight;
        if (@available(iOS 15.0,*)){
            _pagingView.mainTableView.sectionHeaderTopPadding = 0;
        }
        [self.view addSubview:_pagingView];
    }
    return _pagingView;
}

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , 120, 44)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#666666");
        titleView.titleSelectedColor   = FCOLOR(@"#916BFE");
        titleView.titleFont            = PFSCRegular(14);
        titleView.titleSelectedFont    = PFSCMedium(16);
        titleView.titles = @[@"关于TA",@"礼物"];
        titleView.titleColorGradientEnabled   = YES;
        titleView.titleLabelZoomEnabled   = YES;

        titleView.cellSpacing = 0;

        _titleView = titleView;
    }
    return _titleView;
}

- (UIView *)otherView{
    if (!_otherView) {
        _otherView = [UIView new];
        [self.view addSubview:_otherView];
        
        [_otherView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.left.mas_equalTo(0);
            make.bottom.mas_equalTo(-kSafeBottomSpace - 24);
            make.height.mas_equalTo(48);
        }];
        
        for (int i=0; i<2; i++) {
            UIButton *button = [UIButton buttonWithImage:i==0?@"EMO_mine_ygz":@"EMO_mine_37"];
            button.tag = 100+i;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [_otherView addSubview:button];
            
            if (i==0) {
                _focuBtn = button;
                [_focuBtn setImage:IMAGE(@"EMO_mine_ygz") forState:UIControlStateSelected];
                [_focuBtn setImage:IMAGE(@"EMO_mine_gz") forState:UIControlStateNormal];
                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.size.mas_equalTo(SIZE(KSCREEN_W*.357, 48));
                    make.left.mas_equalTo(15);
                    make.top.mas_equalTo(0);
                }];

            }else
            {
                [button mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.size.mas_equalTo(SIZE(KSCREEN_W*.517, 48));
                    make.right.mas_equalTo(-15);
                    make.top.mas_equalTo(0);
                }];

            }
        }
        
        
    }
    return _otherView;
}

- (EMODetailUserInfoView *)userInfoView{
    if (!_userInfoView) {
        _userInfoView = [[EMODetailUserInfoView alloc]init];
    }
    return _userInfoView;
}

- (EMODetailUserGiftsView *)userGiftsView{
    if (!_userGiftsView) {
        _userGiftsView = [[EMODetailUserGiftsView alloc]init];
    }
    return _userGiftsView;
}

- (EMOUserDetailHeaderView *)headerView{
    if (!_headerView) {
        _headerView = [[EMOUserDetailHeaderView alloc]init];
    }
    return _headerView;
}

- (EMODetailInfoNaviView *)naviView{
    if (!_naviView) {
        _naviView = [[EMODetailInfoNaviView alloc]init];
        [self.view addSubview:_naviView];
    }
    return _naviView;
}

- (UIButton *)editBtn{        
    if (!_editBtn) {
        _editBtn = [UIButton buttonWithImage:@"EMO_mine_12"];
//        _editBtn.hidden = YES;
        [self.view addSubview:_editBtn];
        
        [_editBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(195, 48));
            make.bottom.mas_equalTo(-kTabBottomHeight-24);
            make.centerX.mas_equalTo(0);
        }];
    }
    return _editBtn;
}

- (void)buttonAction:(UIButton *)sender{
    if (sender.tag == 100) {
        
        if (self.infoModel.is_black)
        {
            HUD(@"对方被您拉入黑名单，暂时无法关注");
            return;
        }
        [EMONetWork emo_post:api_follower_operate param:@{@"user_id":@(self.infoModel.user_id)} succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc&&!CheckDictNull(response.data)){
                BOOL is_follow = [response.data[@"is_follow"] boolValue];
                sender.selected = is_follow;
            }
        }];
        
    }else{
        // 聊天
        
        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        singleChatVC.user_id = [EMOAPPTool chatUserID:self.infoModel.user_id];
        singleChatVC.isRoomCome=self.isRoomCome;
        
        [self.navigationController pushViewController:singleChatVC animated:YES];
        
    }
}

@end
