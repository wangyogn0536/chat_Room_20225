//
//  EMORoomNaviView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMORoomNaviView.h"

#import "EMORoomUserView.h"

#import "EMORoomTitleView.h"


@interface EMORoomNaviView ()<YBPopupMenuDelegate>

/** <#statements#>  */
@property (nonatomic, strong) UIView   * view;

/** 房间名字 */
@property (nonatomic, strong) EMORoomTitleView   * roomNameLab;

/** 设置 */
@property (nonatomic, strong) UIButton   * setBtn;

/** id  */
@property (nonatomic, strong) UILabel   * idLab;
/** 是否加密  */
@property (nonatomic, strong) UIImageView   * encryptionView;
/** 热度  */
@property (nonatomic, strong) UILabel   * hotLab;
@property (nonatomic, strong) UIView   * hotView;


/** 菜单栏  */
@property (nonatomic, strong) UIButton   * menuBtn;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * actions;

/** 头像  */
@property (nonatomic, strong) UIImageView   * avatarView;

/** 房间详情  */
@property (nonatomic, strong) EMORoomModel   * roomInfo;

/** 房主详情  */
@property (nonatomic, strong) EMOUserInfo   * hostInfo;

/** 个人详情  */
@property (nonatomic, strong) EMOUserInfo   * userInfo;

/** gif 播放次数  */
@property (nonatomic, assign) NSInteger    playCount;

///人员列表
@property(nonatomic,strong)EMORoomUserView * userView;


@end

@implementation EMORoomNaviView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        _view = UIView.new;
        _view.backgroundColor = RGBS(0xffffff, 0.2);
        _view.yy_radius = 18;
        [self addSubview:_view];
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.top.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(180, 36));
        }];

        _idLab = [UILabel labelWithText:@"ID:10088" font:PFSCMedium(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        [_view addSubview:_idLab];
        
        _encryptionView = [[UIImageView alloc]initWithImage:IMAGE(@"room_lock")];
        [_view addSubview:_encryptionView];
        
        _avatarView = [[UIImageView alloc]init];
        _avatarView.contentMode = 2;
        _avatarView.yy_radius = 15;
        _avatarView.userInteractionEnabled = YES;
        [_view addSubview:_avatarView];
        
//        _roomNameLab = [UILabel labelWithFont:PFSCMedium(12) textColor:@"#FEFEFE" textAlignment:0];
        _roomNameLab = [[EMORoomTitleView alloc] initWithFrame:FRAME(39, 3, 90, 16)];
        [_view addSubview:_roomNameLab];

                
        _setBtn = [UIButton buttonWithTitle:@"设置" titleColor:@"#FFFFFF" font:PFSCRegular(10)];
        [_setBtn setBackgroundImage:IMAGE(@"room_setBtn") forState:0];
        [_setBtn addTarget:self action:@selector(collectionAction:) forControlEvents:UIControlEventTouchUpInside];
        [_view addSubview:_setBtn];
        
        
        [_avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(28, 28));
            make.centerY.mas_equalTo(0);
            make.left.mas_equalTo(6);
        }];
                
        [_setBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(0);
            make.right.mas_equalTo(-5);
            make.size.mas_equalTo(SIZE(40, 24));
        }];

        
        [_roomNameLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(39);
            make.top.mas_equalTo(3);
            make.height.mas_equalTo(16);
            make.right.mas_equalTo(_setBtn.mas_left).offset(-5);
        }];
        
        [_encryptionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(39);
            make.bottom.mas_equalTo(-7);
        }];
        
        [_idLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(50);
            make.centerY.mas_equalTo(_encryptionView);
        }];
        
        
        UIView *hotView = [UIView new];
        hotView.backgroundColor = KClearColor;
        [self addSubview:hotView];
        _hotView = hotView;
        
        UIImageView *hotImg = [[UIImageView alloc]initWithImage:IMAGE(@"room_hot")];
        [hotView addSubview:hotImg];
        
        _hotLab = [UILabel labelWithText:@"0" font:PFSCBold(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        [hotView addSubview:_hotLab];

        
        [hotView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_idLab.mas_right).offset(5);
            make.centerY.mas_equalTo(_idLab);
            make.height.mas_equalTo(20);
        }];
        
        [hotImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(10, 10));
            make.left.mas_equalTo(0);
            make.centerY.mas_equalTo(0);
        }];
        
        [_hotLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(hotImg.mas_right).offset(3);
            make.right.mas_equalTo(-5);
            make.top.bottom.mas_equalTo(0);
        }];

        
        _menuBtn = [UIButton buttonWithImage:@"room_menu"];
        [_menuBtn addTarget:self action:@selector(menuAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_menuBtn];
        
        
        [_menuBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(44, 44));
            make.centerY.mas_equalTo(_view);
        }];
        
        [self addSubview:self.userView];

        self.userView.sd_resetLayout
        .centerYEqualToView(_view)
        .rightSpaceToView(_menuBtn, 10)
        .heightIs(30)
        .widthIs(0);
        [self bindHostUserInfo:EMOUserInfo.new room:EMORoomModel.new user:EMOUserInfo.new];
    }
    return self;
}
- (void)updateRoomAvatar:(EMORoomModel *)roomInfo
{
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.avatarView emo_AFImage:roomInfo.cover_url placehoderImage:DEFAULT_USERHEAD];
    });
}

- (void)bindHostUserInfo:(EMOUserInfo *)hostInfo room:(EMORoomModel *)roomInfo user:(nonnull EMOUserInfo *)userInfo{
    
    self.hostInfo = hostInfo;
    self.roomInfo = roomInfo;
    self.userInfo = userInfo;
    
    dispatch_async(dispatch_get_main_queue(), ^{

        [self.avatarView emo_AFImage:roomInfo.cover_url placehoderImage:DEFAULT_USERHEAD];
  
        self.roomNameLab.title = FORMAT(@"%@",roomInfo.room_name);

  
        self.idLab.text = roomInfo.number > 0? FORMAT(@"靓:%zd",roomInfo.number) : FORMAT(@"ID:%zd",roomInfo.room_id);
  
        self.hotLab.text = roomInfo.heat > 10000? FORMAT(@"%.1fw",roomInfo.heat/10000.0) : IntToString(roomInfo.heat);
    
   
        if (self.userInfo.manager == 0)
   
        {
     
            [self.setBtn setHidden:userInfo.is_collect];
      
            [self.setBtn setTitle:userInfo.is_collect?@"已收藏":@"收藏" forState:0];
    }else
    {
        [self.setBtn setHidden:NO];
        [self.setBtn setTitle:@"设置" forState:0];
    }
        
    self.encryptionView.hidden = roomInfo.pwd.length > 2? NO : YES;

    if (roomInfo.pwd.length > 2) {
        
        [self.idLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(50);
            make.centerY.mas_equalTo(_encryptionView);
        }];
        
    }else{
        [self.idLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(39);
            make.centerY.mas_equalTo(_encryptionView);
        }];
    }
    
    });
}
- (void)collectRoomNotification
{
    [self.setBtn setHidden:YES];
}

- (void)menuAction:(UIButton *)sender{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomMenu, @{});
}

///收藏触发
- (void)collectionAction:(UIButton *)sender{
    
    NSLog(@"collectionAction__%@",sender.titleLabel.text);
    if ([sender.titleLabel.text isEqualToString:@"收藏"])
    {
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomCollectRoom, @{});
    }else if ([sender.titleLabel.text isEqualToString:@"设置"])
    {
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomMore, @{});
    }

}
//热度更新
- (void)updateHeatValue:(NSInteger)heat{
    
    self.roomInfo.heat = heat;

    self.hotLab.text = self.roomInfo.heat > 10000? FORMAT(@"%.1fw",self.roomInfo.heat/10000.0) : IntToString(self.roomInfo.heat);
}
- (void)updatePeopleList:(NSArray *)peopleArray
{
    if (CheckArrayNull(peopleArray))
    {
        self.userView.sd_resetLayout
        .centerYEqualToView(_view)
        .rightSpaceToView(_menuBtn, 10)
        .heightIs(30)
        .widthIs(0);
    }else
    {
        self.userView.sd_resetLayout
        .centerYEqualToView(_view)
        .rightSpaceToView(_menuBtn, 10)
        .heightIs(30)
        .widthIs(60);
        self.userView.dataArray=peopleArray;
    }
}

- (EMORoomUserView *)userView
{
    if (!_userView)
    {
        _userView=[EMORoomUserView new];
        [_userView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomUserBank, @{});

        }];
    }
    return _userView;
}

@end
