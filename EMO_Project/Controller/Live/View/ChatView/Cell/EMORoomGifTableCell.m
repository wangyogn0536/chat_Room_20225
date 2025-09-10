//
//  EMORoomGifTableCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/29.
//

#import "EMORoomGifTableCell.h"

#import "EMOUserLevelView.h"

@interface EMORoomGifTableCell ()

/** 头像  */
@property (nonatomic, strong) UIImageView   * avatarView;
@property (nonatomic, strong) UIImageView   * avatarBoxView;

/** <#statements#>  */
@property (nonatomic, strong) UILabel   * nameLab;
/** 聊天气泡  */
@property (nonatomic, strong) UIImageView   * gifView;
/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * sexView;

/** 等级图标  */
@property (nonatomic, strong) EMOUserLevelView   * charmView;

//贵族
@property (nonatomic, strong) UIImageView   * nobleView;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomChatModel   * model;

@end

@implementation EMORoomGifTableCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        
        self.backgroundColor = UIColor.clearColor;
        
        _avatarView = [[UIImageView alloc]initWithImage:IMAGE(DEFAULT_USERHEAD)];
        _avatarView.contentMode = 2;
        _avatarView.yy_radius = 15;
        _avatarView.userInteractionEnabled = YES;
        [self.contentView addSubview:_avatarView];
        [_avatarBoxView addTarget:self action:@selector(avatarAction)];
        
        _avatarBoxView = [[UIImageView alloc]init];
        _avatarBoxView.contentMode = 2;
        _avatarBoxView.userInteractionEnabled = YES;
        [self.contentView addSubview:_avatarBoxView];
        
        UILongPressGestureRecognizer *longPgr = [[UILongPressGestureRecognizer alloc]initWithTarget:self action:@selector(longPressGestureAction:)];
        longPgr.minimumPressDuration = 1;
        [_avatarBoxView addGestureRecognizer:longPgr];

        _nameLab = [UILabel labelWithText:@"昵称最长七个字" font:PFSCRegular(10) textColor:@"#ffffff" textAlignment:0];
        _nameLab.textColor = RGBS(0xffffff, 0.5);
        [self.contentView addSubview:_nameLab];
        

        _gifView = [[UIImageView alloc]init];
        [self.contentView addSubview:_gifView];

        _sexView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_boy_img_1")];
        [self.contentView addSubview:_sexView];
        
        
        [_avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(30, 30));
            make.left.mas_equalTo(15);
            make.top.mas_equalTo(5);
        }];
        
        [_avatarBoxView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(45, 45));
            make.center.mas_equalTo(_avatarView);
        }];
        
        [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_avatarView.mas_right).offset(10);
            make.top.mas_equalTo(5);
            make.height.mas_equalTo(14);
        }];
        
        [_sexView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(16, 16));
            make.left.mas_equalTo(_nameLab.mas_right).offset(5);
            make.centerY.mas_equalTo(_nameLab);
        }];
        
        _charmView = [[EMOUserLevelView alloc]init];
        [self.contentView addSubview:_charmView];
        
        _nobleView = [[UIImageView alloc]init];
        [self.contentView addSubview:_nobleView];
        
        [_charmView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_sexView.mas_right).offset(2);
            make.centerY.mas_equalTo(_nameLab);
            make.size.mas_equalTo(SIZE(45, 20));
        }];
        
        [_nobleView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_charmView.mas_right).offset(2);
            make.centerY.mas_equalTo(_nameLab);
            make.size.mas_equalTo(SIZE(20, 20));
        }];

        
        [_gifView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(55);
            make.top.mas_equalTo(_nameLab.mas_bottom).offset(10);
            make.bottom.mas_equalTo(-5);
            make.size.mas_equalTo(SIZE(70, 70));
        }];
    }
    
    
    return self;
}

- (void)cellDataObj:(EMORoomChatModel *)model{
    
    _model = model;
    
    _nameLab.text = model.fromUserInfo.nickname;
        
    _charmView.levelUrl=model.fromUserInfo.level_info.icon_url;
    _charmView.levelNum=model.fromUserInfo.level_info.level;
    [_nobleView emo_AFImage:model.fromUserInfo.nobel_info.icon_url placehoderImage:@" "];
    _sexView.image = model.fromUserInfo.sex==1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");

    [_avatarView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];
    [_avatarBoxView emo_AFImage:model.fromUserInfo.dress_info.seat_url placehoderImage:@" "];

    [_gifView emo_AFImage:model.content placehoderImage:@" "];

}

- (void)avatarAction{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomLookUserDetail, @{@"userId":@(self.model.fromUserInfo.user_id)});

    
}


- (void)longPressGestureAction:(UILongPressGestureRecognizer *)longPressRecognizer{
    
    if (longPressRecognizer.state != UIGestureRecognizerStateBegan) return ;
    
    if (self.model.fromUserInfo.user_id == USER.info.user_id) {
        HUD(@"爱生活，爱自己");
        return;
    }
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomAtUserAction, @{@"name":self.model.fromUserInfo.nickname});
    
}

@end
