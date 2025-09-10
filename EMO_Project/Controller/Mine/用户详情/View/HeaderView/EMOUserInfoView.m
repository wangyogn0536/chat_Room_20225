//
//  EMOUserInfoView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOUserInfoView.h"
#import "EMOAddressBookVC.h"
#import "EMOUserLevelView.h"

#import "EMOUserSKillVIew.h"

#import "EMOGoOrderViewController.h"

@interface EMOUserInfoView ()

@property (nonatomic, strong) UIImageView   * bgAvatarView;

/* avatar img **/
@property (nonatomic, strong) UIImageView   * avatarView;
/** 头像框  */
@property (nonatomic, strong) UIImageView   * boxView;

/* name **/
@property (nonatomic, strong) UILabel   * nameLab;
/* id **/
@property (nonatomic, strong) UILabel   * idLab;
/* detail **/
@property (nonatomic, strong) UILabel   * detailLab;
@property (nonatomic, strong) UIImageView   * sexImg;


/* 访客 **/
@property (nonatomic, strong) UILabel   * fangkeLab;
/* 关注 **/
@property (nonatomic, strong) UILabel   * guanZhuLab;
/* 粉丝 **/
@property (nonatomic, strong) UILabel   * fansLab;


@property (nonatomic, strong) EMOUserLevelView   * levelImg;

@property (nonatomic, strong) UIImageView   * nobelImg;

@property (nonatomic, strong) UIView   * skillBgView;

@property (nonatomic, strong) UILabel   * skillLab;

@property (nonatomic, strong) EMOUserSKillVIew *  skillView;


@property (nonatomic, strong) UIView   * roomView;
@property (nonatomic, strong) UIView   * roomGradView;
@property (nonatomic, strong) UIImageView   * roomImg;
@property (nonatomic, strong) UIImageView   * roomBoxImg;
@property (nonatomic, strong) UILabel   * goLab;

@end

@implementation EMOUserInfoView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.backgroundColor = UIColor.whiteColor;
        
        _bgAvatarView= [UIImageView new];
        _bgAvatarView.userInteractionEnabled=YES;
        _bgAvatarView.contentMode=UIViewContentModeScaleAspectFill;
        [self addSubview:_bgAvatarView];

        [_bgAvatarView addTarget:self action:@selector(userHeadPhotoAction)];

        _avatarView = [UIImageView new];
        _avatarView.yy_radius = 33;
        _avatarView.contentMode = 2;
        [self addSubview:_avatarView];
        
        
        _boxView = [[UIImageView alloc]init];
        [self addSubview:_boxView];

        _nameLab = [UILabel labelWithText:@"舒文" font:PFSCRegular(19) textColor:@"#ffffff" textAlignment:0];
        [self addSubview:_nameLab];
        
        _sexImg = [UIImageView new];
        [self addSubview:_sexImg];
                
        
        _idLab = [UILabel labelWithText:@"ID:544849" font:PFSCRegular(11) textColor:@"#ffffff" textAlignment:0];
        [self addSubview:_idLab];
                
        [_idLab addTarget:self action:@selector(idTextCopyAction)];
        UIButton *idCopyBtn = [UIButton buttonWithImage:@"EMO_room_btn_15"];
        [idCopyBtn addTarget:self action:@selector(idTextCopyAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:idCopyBtn];

        
        _nobelImg = [UIImageView new];
        [self addSubview:_nobelImg];

        _levelImg = [EMOUserLevelView new];
        [self addSubview:_levelImg];

        _detailLab = [UILabel labelWithText:@"红红火火，恍恍惚惚" font:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:0];
        _detailLab.numberOfLines = 1;
        [self addSubview:_detailLab];
     
        _roomView = [UIView new];
        _roomView.clipsToBounds=YES;
        [self addSubview:_roomView];
        [_roomView addTarget:self action:@selector(gotoCurrentRoomAction)];

        _roomGradView= [UIView new];
        _roomGradView.clipsToBounds=YES;
        [_roomView addSubview:_roomGradView];
        _goLab = [UILabel labelWithText:@"去找TA" font:PFSCRegular(15) textColor:@"#FFFFFF" textAlignment:0];
        [_roomView addSubview:_goLab];
        
        _roomImg = [UIImageView new];
        [_roomView addSubview:_roomImg];
        _roomBoxImg = [UIImageView new];
        _roomBoxImg.image=IMAGE(@"EMO_user_cirle");
        [_roomView addSubview:_roomBoxImg];

        [_roomView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.top.mas_equalTo(222);
            make.size.mas_equalTo(SIZE(140, 60));
        }];
        
        [_roomGradView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.top.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(114, 40));
        }];

        _roomGradView.gradientStyle=GradientStyleLeftToRight;
        _roomGradView.gradientAColor=FCOLOR(@"#7375FD");
        _roomGradView.gradientBColor=FCOLOR(@"#B199FD");


        [_goLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-20);
            make.centerY.mas_equalTo(_roomView);
            make.height.mas_equalTo(20);
        }];
        [_roomImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(10);
            make.centerY.mas_equalTo(_roomView);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        _roomImg.circle=YES;
        [_roomBoxImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.mas_equalTo(_roomImg);
            make.size.mas_equalTo(SIZE(60, 60));
        }];
        
        [_bgAvatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.mas_equalTo(0);
        }];

        [_avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(25);
            make.top.mas_equalTo(178);
            make.size.mas_equalTo(SIZE(70, 70));
        }];
        
        [_boxView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.mas_equalTo(self.avatarView);
            make.size.mas_equalTo(SIZE(90, 90));
        }];

        
        [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(20);
            make.left.mas_equalTo(15);
            make.top.mas_equalTo(_avatarView.mas_bottom).offset(20);
        }];
        
        [_sexImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_nameLab.mas_right).offset(5);
            make.centerY.mas_equalTo(_nameLab);
        }];
        
        [_idLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.top.mas_equalTo(_nameLab.mas_bottom).offset(5);
            make.height.mas_equalTo(19);
        }];
        
        [idCopyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_idLab.mas_right).offset(0);
            make.size.mas_equalTo(SIZE(23, 19));
            make.centerY.mas_equalTo(_idLab);
        }];
        
        [_nobelImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(idCopyBtn.mas_right).offset(5);
            make.size.mas_equalTo(SIZE(25, 25));
            make.centerY.mas_equalTo(_idLab);
        }];
        

        [_levelImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_nobelImg.mas_right).offset(10);
            make.size.mas_equalTo(SIZE(45, 17));
            make.centerY.mas_equalTo(_idLab);
        }];
        
        [_detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.height.mas_equalTo(17);
            make.top.mas_equalTo(_idLab.mas_bottom).offset(13);
        }];
                
        NSArray *titles = @[@"访客",@"关注",@"粉丝"];
        for (int i=0; i<3; i++) {
            UIButton *button = [UIButton buttonWithTitle:@"" titleColor:@"#FFFFFF" font:PFSCRegular(11)];
            button.tag = i;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [self addSubview:button];
    
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                if (i==0) {
                    make.left.mas_equalTo(5);
                }else if (i==1){
                    make.left.mas_equalTo(75);
                }else{
                    make.left.mas_equalTo(145);
                }
                make.size.mas_equalTo(SIZE(70, 35));
                make.top.mas_equalTo(_detailLab.mas_bottom).offset(10);
            }];
                        
            if (i==0) {
                _fangkeLab = [UILabel labelWithText:@"0" font:PFSCRegular(11) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
                [button addSubview:_fangkeLab];
                [_fangkeLab mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.top.left.right.bottom.mas_equalTo(0);
                }];
            }else if (i==1) {
                _guanZhuLab = [UILabel labelWithText:@"0" font:PFSCRegular(11) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
                [button addSubview:_guanZhuLab];
                [_guanZhuLab mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.top.left.right.bottom.mas_equalTo(0);
                }];
            }else{
                _fansLab = [UILabel labelWithText:@"0" font:PFSCRegular(11) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
                [button addSubview:_fansLab];
                [_fansLab mas_makeConstraints:^(MASConstraintMaker *make) {
                    make.top.left.right.bottom.mas_equalTo(0);
                }];
            }
        }
        
        _skillBgView =[UIView new];
        _skillBgView.backgroundColor=WhiteColor;
        [self addSubview:_skillBgView];

        [_skillBgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(0);
            make.height.mas_equalTo(160);
            make.left.right.mas_equalTo(0);
        }];

        _skillBgView.cornerDirection=CornerDirectionLeftTop|CornerDirectionRightTop;
        _skillBgView.cornerRadius=10;
        
        _skillLab = [UILabel labelWithText:@"技能橱窗" font:PFSCMedium(16) textColor:@"#333333" textAlignment:0];
        
        [_skillBgView addSubview:_skillLab];

        [_skillLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(24);
            make.height.mas_equalTo(18);
            make.left.mas_equalTo(15);
        }];

        _skillView =[[EMOUserSKillVIew alloc] initWithFrame:CGRectMake(15, 58, KSCREEN_W-30, 72)];
        [_skillBgView addSubview:_skillView];
        _skillView.cornerRadius=15;
        _skillView.borderColor=FCOLOR(@"#DDDDDD");
        _skillView.borderWidth=.5;

        [_skillBgView setHidden:YES];
        WS(weakSelf);
        _skillView.tapActionBlock = ^(EMOSkillModel * _Nonnull model) {
            EMOGoOrderViewController * orderVC =[EMOGoOrderViewController new];
            orderVC.model=model;
            orderVC.userIdStr=IntToString(weakSelf.infoModel.user_id);
            orderVC.hidesBottomBarWhenPushed = YES;
            [[EMOCommenMethods currentVC].navigationController pushViewController:orderVC animated:YES];
        };
    }
    return self;
}


- (void)setInfoModel:(EMOUserInfoModel *)infoModel{
    _infoModel = infoModel;
    
    _nameLab.text = infoModel.nickname;
    _idLab.text = infoModel.number? FORMAT(@"靓:%zd",infoModel.number) : FORMAT(@"ID:%zd",infoModel.user_id);
    _detailLab.text = infoModel.autograph.length > 0? infoModel.autograph : @"这个人很懒，什么也没留下~";
    _guanZhuLab.text = FORMAT(@"%@关注",IntToString(infoModel.follow_count));
    _fansLab.text = FORMAT(@"%@粉丝",IntToString(infoModel.fen_count));
    _fangkeLab.text = FORMAT(@"%@访客",IntToString(infoModel.visitor_count));
    

    [_bgAvatarView emo_AFImage:infoModel.avatar placehoderImage:@""];
    [_avatarView emo_AFImage:infoModel.avatar placehoderImage:DEFAULT_USERHEAD];
    
    _sexImg.image = infoModel.sex==1? IMAGE(@"性别男"):IMAGE(@"性别女");
    
    [_boxView sd_setImageWithURL:URL(infoModel.avatar_frame)];
    
    if (infoModel.level_info)
    {
        _levelImg.levelUrl=infoModel.level_info.icon_url;
        _levelImg.levelNum=infoModel.level_info.level;
    }
    [_nobelImg emo_AFImage:infoModel.nobel_info.icon_url placehoderImage:@" "];
    
    
    if (infoModel.user_id == USER.info.user_id)
    {
        _roomView.hidden = YES;
        [_skillBgView setHidden:YES];

    }else
    {
        if (self.infoModel&&!CheckArrayNull(self.infoModel.skill_info))
        {
            [_skillBgView setHidden:NO];
            _skillView.dataArray=self.infoModel.skill_info.mutableCopy;
        }else
        {
            [_skillBgView setHidden:YES];
        }

        if (infoModel.curr_room) {
            _roomView.hidden = NO;
            [_roomImg emo_AFImage:infoModel.curr_room.avatar placehoderImage:@""];
        }else
        {
            _roomView.hidden = YES;
        }
    }


}
-(void)gotoCurrentRoomAction
{
    if (self.infoModel.curr_room.room_id!=0) {

        if (EMOLiveManager.shared.roomIdStr.length >0)
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(self.infoModel.curr_room.room_id) roomName:self.infoModel.curr_room.room_name pwd:@"" creat:NO];
            }];
        }else
        {
            [EMOLiveManager.shared joinRoomAction:IntToString(self.infoModel.curr_room.room_id) roomName:self.infoModel.curr_room.room_name pwd:@"" creat:NO];
        }
        
    }

}
-(void)userHeadPhotoAction
{
    NSMutableArray *photos = [NSMutableArray new];
    if (!KStringIsNull(self.infoModel.avatar))
    {
        GKPhoto *photo = [GKPhoto new];
        photo.url = [NSURL URLWithString:self.infoModel.avatar];
        [photos addObject:photo];
    }
    
    [self.infoModel.album_url enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        GKPhoto *photo = [GKPhoto new];
        photo.url = [NSURL URLWithString:obj];
        [photos addObject:photo];
    }];

    GKPhotoBrowser *browser = [GKPhotoBrowser photoBrowserWithPhotos:photos currentIndex:0];
    browser.showStyle = GKPhotoBrowserShowStyleNone;
    browser.loadStyle = GKPhotoBrowserLoadStyleDeterminate;
    browser.hideStyle = GKPhotoBrowserHideStyleZoomScale;   // 缩放隐藏
    browser.loadStyle = GKPhotoBrowserLoadStyleIndeterminateMask; // 不明确的加载方式带阴影
    
    browser.failStyle=GKPhotoBrowserFailStyleOnlyImage;
    browser.failureImage=IMAGE(DEFAULT_USERHEAD);
    browser.maxZoomScale = 20.0f;
    browser.doubleZoomScale = 2.0f;
    [browser showFromVC:[EMOCommenMethods currentVC]];

}
- (void)buttonAction:(UIButton *)sender{
    
    if (sender.tag < 3) {
        
        if (USER.info.user_id != self.infoModel.user_id) {
            return;
        }
        
        if (sender.tag == 0) {
            
            UIViewController *vc = [NSClassFromString(@"EMOMineVisitorsVC") new];
            [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
            return;
        }
        
        EMOAddressBookVC *vc = EMOAddressBookVC.new;
        vc.defaultSelectedIndex = sender.tag;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }

    
}

- (void)idTextCopyAction{
    
    UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
    pasteboard.string = IntToString(self.infoModel.user_id);
    
    if (pasteboard == nil) {
        HUD(@"ID复制失败");
    } else {
        HUD(@"ID复制成功");
    }
    
}

- (void)dealloc{
    [[EMORecordPlayManager instance] stop];
}


@end
