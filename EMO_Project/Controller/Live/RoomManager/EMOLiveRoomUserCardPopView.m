//
//  EMOLiveRoomUserCardPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import "EMOLiveRoomUserCardPopView.h"

#import "EMOLiveUserCardSKillView.h"

#import "EMOUserLevelView.h"


@interface EMOLiveRoomUserCardPopView ()

@property (nonatomic, strong) EMOUserInfoModel   * userModel;
/** 头像  */
@property (nonatomic, strong) UIImageView   * avatarView;
/** 头像框  */
@property (nonatomic, strong) UIImageView   * avatarBoxView;
/** 举报  */
@property (nonatomic, strong) UIButton   * reportBtn;

@property (nonatomic, strong) UIButton   * focesBtn;

/** id  */
@property (nonatomic, strong) UILabel   * idLab;
/** 复制  */
@property (nonatomic, strong) UIButton   * ccopyBtn;

//所在地
@property (nonatomic, strong) UILabel   * addressLab;

/** 名字  */
@property (nonatomic, strong) UILabel   * nickLab;
/** 性别图片  */
@property (nonatomic, strong) UIImageView   * sexView;

///签名
@property (nonatomic, strong) UILabel   * signLab;

@property (nonatomic, strong) EMOUserLevelView   * leverView;

@property (nonatomic, strong) UIImageView   * jueweiView;


/** 特权  */
@property (nonatomic, strong) YYLabel   * privilegeLab;
/** 主页  */
@property (nonatomic, strong) UIButton   * mainBtn;
/** 私聊  */
@property (nonatomic, strong) UIButton   * chatBtn;

/** @ ta  */
@property (nonatomic, strong) UIButton   * aiteBtn;

/** 打赏  */
@property (nonatomic, strong) UIButton   * rewardBtn;

/** 转账  */
@property (nonatomic, strong) UIButton   * zhuanBtn;

/** bottom view  */
@property (nonatomic, strong) UIView   * bottomView;


@property (nonatomic, strong) EMOLiveUserCardSKillView   * skillView;


@end


@implementation EMOLiveRoomUserCardPopView

- (instancetype)initWithFrame:(CGRect)frame UserModel:(EMOUserInfoModel *)model MineModel:(EMOUserInfo *)mineModel
{
    self = [super initWithFrame:frame];
    if (self) {
        self.userModel=model;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");

        self.hiddenHeight=0;
        CGFloat height =0;
        if (model.user_id==mineModel.user_id)
        {
            [self.bottomView setHidden:YES];
            [self.focesBtn setHidden:YES];

            height=230;

            [self.skillView setHidden:NO];
            if (CheckArrayNull(model.skill_info))
            {
                height=183;
                [self.skillView setHidden:YES];
            }else{
                self.skillView.skillArray=model.skill_info.mutableCopy;
            }
        }else
        {
            height=323;
            [self.bottomView setHidden:NO];
            [self.focesBtn setHidden:NO];
            [self.skillView setHidden:NO];

            if (model.is_follow)
            {
                [self.focesBtn setHidden:YES];
            }

            if (CheckArrayNull(model.skill_info))
            {
                height=283;
                [self.skillView setHidden:YES];
            }else{
                self.skillView.skillArray=model.skill_info.mutableCopy;
            }

        }
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(0);
            make.height.mas_equalTo(height);
        }];

        [self.avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
        [self.avatarBoxView emo_AFImage:model.avatar_frame placehoderImage:@" "];

        self.nickLab.text=KIFISNULL(model.nickname);
        
        [self.sexView setImage:IMAGE(model.sex==2?@"性别女":@"性别男")];
        
        self.idLab.text = model.number > 0? FORMAT(@"靓:%zd",model.number) : FORMAT(@"ID:%zd",model.user_id);

        self.addressLab.text=KIFISNULL(model.city);
        
        if (!KStringIsNull(model.autograph)) {
            self.signLab.text=model.autograph;

        }
        self.leverView.levelUrl=model.level_info.icon_url;
        self.leverView.levelNum=model.level_info.level;
        [self.jueweiView emo_AFImage:model.nobel_info.icon_url placehoderImage:@" "];

        
        [self setupUILayout];
        [self makeBottomConstraints];

    }
    return self;
}
-(void)buttonOtherAction:(UIButton *)sender
{
    if (sender.tag==10)
    {
        ///copy
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        if (self.userModel.number>0)
        {
            pasteboard.string = IntToString(self.userModel.number);
        }else
        {
            pasteboard.string = IntToString(self.userModel.user_id);
        }

        if (pasteboard == nil) {
            HUD(@"ID复制失败");
        } else {
            HUD(@"ID复制成功");
        }

    }else if (sender.tag==11)
    {
        ///主页
        EMOUserDetailController *vc = EMOUserDetailController.new;
        vc.user_id = self.userModel.user_id;
        vc.isRoomCome=YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];

    }else if (sender.tag==12)
    {
        ///聊天
        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        
        singleChatVC.user_id = [EMOAPPTool chatUserID:self.userModel.user_id];

        singleChatVC.isRoomCome=YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:singleChatVC animated:YES];

    }else if (sender.tag==13)
    {
        ///@ta
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomAtUserAction, @{@"name":self.userModel.nickname});

        [self closeView];
    }else if (sender.tag==14)
    {
        ///打赏
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExceptional, @{@"model":self.userModel});

    }else if (sender.tag==101)
    {
        ///举报
        EMOReportController *vc = EMOReportController.new;
        vc.titleStr=@"举报用户";
        vc.user_id = self.userModel.user_id;
        vc.room_id = KStringToInt(EMOLiveManager.shared.roomIdStr);
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }else if (sender.tag==102)
    {
        ///关注
        [self focesOpertation];
    }
}

-(void)focesOpertation
{
    WS(weakSelf);
    [EMONetWork emo_post:api_follower_operate param:@{@"user_id":@(self.userModel.user_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){
            BOOL is_follow = [response.data[@"is_follow"] boolValue];
            HUD(@"关注成功");
            if (is_follow)
            {
                [weakSelf.focesBtn setHidden:YES];
                weakSelf.userModel.is_follow=is_follow;
            }
        }
    }];

}

-(void)setupUILayout
{
    
    [self.avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(SIZE(60, 60));
        make.top.mas_equalTo(-13);
        make.left.mas_equalTo(20);
    }];
    
    [self.avatarBoxView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(SIZE(86, 86));
        make.center.mas_equalTo(self.avatarView);
    }];
    
    [self.reportBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(SIZE(34, 34));
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(15);
    }];
    [self.focesBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(SIZE(90, 34));
        make.right.mas_equalTo(self.reportBtn.mas_left).offset(-11);
        make.center.mas_equalTo(self.reportBtn);
    }];

    
    [self.nickLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.avatarView.mas_bottom).offset(15);
        make.left.mas_equalTo(20);
        make.height.mas_equalTo(18);
    }];
    
    [self.sexView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.mas_equalTo(self.nickLab);
        make.left.mas_equalTo(self.nickLab.mas_right).offset(8);
        make.size.mas_equalTo(SIZE(13, 13));
    }];

    
    UIView *idView = [UIView new];
    idView.backgroundColor = UIColor.clearColor;
    [self.mainView addSubview:idView];
    
    [idView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.top.mas_equalTo(self.nickLab.mas_bottom).offset(8);
        make.height.mas_equalTo(14);
    }];
    
    [idView addSubview:self.idLab];
    [idView addSubview:self.ccopyBtn];
    
    [self.idLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.bottom.mas_equalTo(0);
    }];
    [self.ccopyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.idLab.mas_right);
        make.size.mas_equalTo(SIZE(33, 14));
        make.right.mas_equalTo(0);
    }];
    UIView *line1 = [UIView new];
    line1.backgroundColor = FCOLOR(@"#DBD9DC");
    [self.mainView addSubview:line1];
    
    [line1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(idView.mas_right).offset(10);
        make.centerY.mas_equalTo(idView);
        make.size.mas_equalTo(SIZE(1, 9));
    }];
    [self.addressLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(line1.mas_right).offset(10);
        make.centerY.mas_equalTo(line1);
    }];

    [self.leverView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.size.mas_equalTo(SIZE(45, 17));
        make.top.mas_equalTo(idView.mas_bottom).offset(8);
    }];

    [self.jueweiView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.leverView.mas_right).offset(10);
        make.height.mas_equalTo(18);
        make.width.mas_equalTo(18);
        make.centerY.mas_equalTo(self.leverView);
    }];

    [self.signLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.leverView.mas_bottom).offset(10);
        make.height.mas_equalTo(15);
        make.left.mas_equalTo(20);
    }];
    
    [self.skillView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.signLab.mas_bottom).offset(14);
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.height.mas_equalTo(47);
    }];
    self.skillView.cornerRadius=10;

    [self.bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-kSafeBottomSpace);
        make.left.right.mas_equalTo(0);
        make.height.mas_equalTo(53);
    }];
    

}

- (UIImageView *)avatarView{
    if (!_avatarView) {
        _avatarView = [[UIImageView alloc]init];
        _avatarView.yy_radius = 60/2;
        _avatarView.backgroundColor = UIColor.grayColor;
        _avatarView.contentMode = 2;
        [self.mainView addSubview:_avatarView];
    }
    return _avatarView;
}

- (UIImageView *)avatarBoxView{
    if (!_avatarBoxView) {
        _avatarBoxView = [[UIImageView alloc]init];
        _avatarBoxView.contentMode = 2;
        [self.mainView addSubview:_avatarBoxView];
    }
    return _avatarBoxView;
}

- (UILabel *)nickLab{
    if (!_nickLab) {
        _nickLab = [UILabel labelWithText:@"木木子" font:PFSCRegular(19) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        [self.mainView addSubview:_nickLab];
    }
    return _nickLab;
}
- (UIImageView *)sexView{
    if (!_sexView) {
        _sexView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_boy_img_2")];
        [self.mainView addSubview:_sexView];

    }
    return _sexView;
}

- (UIButton *)reportBtn{
    if (!_reportBtn) {
        _reportBtn = [UIButton buttonWithImage:@"room_jubao"];
        [_reportBtn addTarget:self action:@selector(buttonOtherAction:) forControlEvents:UIControlEventTouchUpInside];
        _reportBtn.tag = 101;
        [self.mainView addSubview:_reportBtn];
    }
    return _reportBtn;
}
- (UIButton *)focesBtn{
    if (!_focesBtn) {
        _focesBtn = [UIButton buttonWithImage:@"room_guanzhu"];
        [_focesBtn addTarget:self action:@selector(buttonOtherAction:) forControlEvents:UIControlEventTouchUpInside];
        _focesBtn.tag = 102;
        [self.mainView addSubview:_focesBtn];
    }
    return _focesBtn;
}


- (UILabel *)idLab{
    if (!_idLab) {
        _idLab = [UILabel labelWithText:@"ID:123456" font:PFSCRegular(11) textColor:@"#DEDAD5" textAlignment:0];
    }
    return _idLab;
}

- (UIButton *)ccopyBtn{
    if (!_ccopyBtn) {
        _ccopyBtn = [UIButton buttonWithImage:@"EMO_room_btn_15"];
        [_ccopyBtn addTarget:self action:@selector(buttonOtherAction:) forControlEvents:UIControlEventTouchUpInside];
        _ccopyBtn.tag = 10;
    }
    return _ccopyBtn;
}
- (UILabel *)addressLab{
    if (!_addressLab) {
        _addressLab = [UILabel labelWithText:@"苏州" font:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:0];
        [self.mainView addSubview:_addressLab];
    }
    return _addressLab;
}


- (EMOUserLevelView *)leverView{
    if (!_leverView) {
        _leverView = [EMOUserLevelView new];
        [self.mainView addSubview:_leverView];
    }
    return _leverView;
}
- (UIImageView *)jueweiView{
    if (!_jueweiView) {
        _jueweiView = [UIImageView new];
        [self.mainView addSubview:_jueweiView];
    }
    return _jueweiView;
}
- (UILabel *)signLab{
    if (!_signLab) {
        _signLab = [UILabel labelWithText:@"这个人好懒呀，怎么什么都没有留下" font:PFSCRegular(14) textColor:@"#ffffff" textAlignment:0];
        [self.mainView addSubview:_signLab];
    }
    return _signLab;
}


- (UIButton *)mainBtn{
    if (!_mainBtn) {
        _mainBtn = [UIButton buttonWithTitle:@"主页" titleColor:@"#FFFFFF" font:PFSCRegular(14)];
        [_mainBtn addTarget:self action:@selector(buttonOtherAction:) forControlEvents:UIControlEventTouchUpInside];
        _mainBtn.tag = 11;
        [self.bottomView addSubview:_mainBtn];
    }
    return _mainBtn;
}

- (UIButton *)chatBtn{
    if (!_chatBtn) {
        _chatBtn = [UIButton buttonWithTitle:@"打招呼" titleColor:@"#FFFFFF" font:PFSCRegular(14)];
        [_chatBtn addTarget:self action:@selector(buttonOtherAction:) forControlEvents:UIControlEventTouchUpInside];
        _chatBtn.tag = 12;
        [self.bottomView addSubview:_chatBtn];
    }
    return _chatBtn;
}

- (UIButton *)aiteBtn{
    if (!_aiteBtn) {
        _aiteBtn = [UIButton buttonWithTitle:@"@Ta" titleColor:@"#FFFFFF" font:PFSCRegular(14)];
        [_aiteBtn addTarget:self action:@selector(buttonOtherAction:) forControlEvents:UIControlEventTouchUpInside];
        _aiteBtn.tag = 13;
        [self.bottomView addSubview:_aiteBtn];
    }
    return _aiteBtn;
}


- (UIButton *)rewardBtn{
    if (!_rewardBtn) {
        _rewardBtn = [UIButton buttonWithTitle:@"送礼物" titleColor:@"#FD51FF" font:PFSCMedium(14)];
        [_rewardBtn addTarget:self action:@selector(buttonOtherAction:) forControlEvents:UIControlEventTouchUpInside];
        _rewardBtn.tag = 14;
        [self.bottomView addSubview:_rewardBtn];
    }
    return _rewardBtn;
}



- (UIView *)bottomView{
    if (!_bottomView) {
        _bottomView = [UIView new];
        _bottomView.backgroundColor = UIColor.clearColor;
        [self.mainView addSubview:_bottomView];
    }
    return _bottomView;
}

- (EMOLiveUserCardSKillView *)skillView
{
    if (!_skillView) {
        _skillView=[EMOLiveUserCardSKillView new];
        [self.mainView addSubview:_skillView];
    }
    return _skillView;
}
- (void)makeBottomConstraints{
    
    CGFloat itemW =(KSCREEN_W-3)/4;
    
    UIView *line1 = [UIView new];
    line1.backgroundColor = FCOLOR(@"#DBD9DC");
    UIView *line2 = [UIView new];
    line2.backgroundColor = FCOLOR(@"#DBD9DC");
    UIView *line3 = [UIView new];
    line3.backgroundColor = FCOLOR(@"#DBD9DC");
    [self.bottomView addSubview:line1];

    [self.bottomView addSubview:line2];
    [self.bottomView addSubview:line3];

    [self.mainBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.centerY.mas_equalTo(self.bottomView);
        make.size.mas_equalTo(SIZE(itemW, 50));
    }];
    [line1 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.mainBtn.mas_right).offset(0);
        make.centerY.mas_equalTo(self.bottomView);
        make.size.mas_equalTo(SIZE(1, 9));
    }];

    [self.chatBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.mainBtn.mas_right).offset(1);
        make.centerY.mas_equalTo(self.bottomView);
        make.size.mas_equalTo(SIZE(itemW, 50));
    }];
    [line2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.chatBtn.mas_right).offset(0);
        make.centerY.mas_equalTo(self.bottomView);
        make.size.mas_equalTo(SIZE(1, 9));
    }];

    [self.aiteBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.chatBtn.mas_right).offset(1);
        make.centerY.mas_equalTo(self.bottomView);
        make.size.mas_equalTo(SIZE(itemW, 50));
    }];
    [line3 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.aiteBtn.mas_right).offset(0);
        make.centerY.mas_equalTo(self.bottomView);
        make.size.mas_equalTo(SIZE(1, 9));
    }];
    [self.rewardBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.aiteBtn.mas_right).offset(1);
        make.centerY.mas_equalTo(self.bottomView);
        make.size.mas_equalTo(SIZE(itemW, 50));
    }];

}


- (void)startAnimation
{
    [UIView animateWithDuration:0.2 animations:^{
        self.hidden = NO;
    } completion:^(BOOL finished) { }];
}

@end
