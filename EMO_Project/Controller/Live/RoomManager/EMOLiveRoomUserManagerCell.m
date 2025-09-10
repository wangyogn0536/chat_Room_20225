//
//  EMOLiveRoomUserManagerCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOLiveRoomUserManagerCell.h"

@interface EMOLiveRoomUserManagerCell ()


@property(nonatomic,strong)UILabel * sortLab;

@property(nonatomic,strong)UIImageView * avatarImgView;

@property(nonatomic,strong)UILabel * nameLab;

@property(nonatomic,strong)UILabel * userIdLab;

@property(nonatomic,strong)UILabel * fjTimeLab;

@property(nonatomic,strong)UILabel * managerTagLab;

@end

@implementation EMOLiveRoomUserManagerCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        self.contentView.backgroundColor=KClearColor;
        self.backgroundColor=KClearColor;
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.sortLab];

    [self.contentView addSubview:self.avatarImgView];
    [self.contentView addSubview:self.nameLab];
    [self.contentView addSubview:self.userIdLab];
    [self.contentView addSubview:self.managerTagLab];
    [self.contentView addSubview:self.fjTimeLab];

}

-(void)setDataModel:(EMOBaseModel *)dataModel
{

    self.sortLab.text=FORMAT(@"%ld",self.sd_indexPath.row+1);

    if (self.type!=EMOILiveRoomEndUser)
    {
        EMOUserInfo * infoModel =(EMOUserInfo *)dataModel;
        [self.avatarImgView sd_setImageWithURL:[NSURL URLWithString:infoModel.avatar] placeholderImage:IMAGE(@"jing_boy_avatar_selected")];
        self.nameLab.text=infoModel.nickname;
        self.userIdLab.text=FORMAT(@"ID:%ld",infoModel.user_id);
        
        [self.managerTagLab setHidden:NO];
        [self.fjTimeLab setHidden:YES];
        
        if (infoModel.manager==2)
        {
            [self.managerTagLab setText:@"房主"];
        }else if (infoModel.manager==1)
        {
            [self.managerTagLab setText:@"管理员"];
        }else
        {
            [self.managerTagLab setHidden:YES];
        }
    }else
    {
        
        EMOBannedModel * infoModel =(EMOBannedModel *)dataModel;
        [self.avatarImgView sd_setImageWithURL:[NSURL URLWithString:infoModel.out_avatar] placeholderImage:IMAGE(@"jing_boy_avatar_selected")];
        self.nameLab.text=infoModel.out_nickname;
        self.userIdLab.text=FORMAT(@"ID:%ld",infoModel.out_user_id);

        [self.managerTagLab setHidden:YES];
        [self.fjTimeLab setHidden:NO];
    }

    
    self.sortLab.sd_resetLayout
    .leftSpaceToView(self.contentView, 5)
    .centerYEqualToView(self.contentView)
    .heightIs(20)
    .widthIs(30);

    self.avatarImgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 37)
    .centerYEqualToView(self.contentView)
    .heightIs(48)
    .widthIs(48);
    self.avatarImgView.circle=YES;
    

    self.nameLab.sd_resetLayout
    .leftSpaceToView(self.avatarImgView, 15)
    .topEqualToView(self.avatarImgView)
    .heightRatioToView(self.avatarImgView, .5);
    
    [self.nameLab setSingleLineAutoResizeWithMaxWidth:150];
    
    self.userIdLab.sd_resetLayout
    .leftSpaceToView(self.avatarImgView, 15)
    .topSpaceToView(self.nameLab, 0)
    .heightRatioToView(self.avatarImgView, .5);
    [self.userIdLab setSingleLineAutoResizeWithMaxWidth:130];

    self.managerTagLab.sd_resetLayout
    .rightSpaceToView(self.contentView, 25)
    .centerYEqualToView(self.contentView)
    .heightIs(20)
    .widthIs(50);
    
    self.managerTagLab.cornerRadius=4;
    
    
    self.fjTimeLab.sd_resetLayout
    .rightSpaceToView(self.contentView, 20)
    .centerYEqualToView(self.contentView)
    .heightIs(20);
    [self.fjTimeLab setSingleLineAutoResizeWithMaxWidth:150];

}


#pragma mark lazy

- (UILabel *)sortLab
{
    if (!_sortLab)
    {
        _sortLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _sortLab;
}

- (UIImageView *)avatarImgView
{
    if (!_avatarImgView)
    {
        _avatarImgView =[UIImageView new];
        _avatarImgView.contentMode=UIViewContentModeScaleAspectFill;
        _avatarImgView.clipsToBounds=YES;
    }
    return _avatarImgView;
}
- (UILabel *)nameLab
{
    if (!_nameLab)
    {
        _nameLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _nameLab;
}

- (UILabel *)userIdLab
{
    if (!_userIdLab)
    {
        _userIdLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
        _userIdLab.textColor=[UIColor colorWithHexString:@"#ffffff" alpha:.6];
    }
    return _userIdLab;
}

- (UILabel *)managerTagLab
{
    if (!_managerTagLab)
    {
        _managerTagLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        _managerTagLab.text=@"管理员";
        _managerTagLab.backgroundColor=FCOLOR(@"#5B92F0");
    }
    return _managerTagLab;
}

- (UILabel *)fjTimeLab
{
    if (!_fjTimeLab)
    {
        _fjTimeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentRight];
    }
    return _fjTimeLab;
}

@end
