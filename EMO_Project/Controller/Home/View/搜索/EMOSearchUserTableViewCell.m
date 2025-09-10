//
//  EMOSearchUserTableViewCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOSearchUserTableViewCell.h"

#import "EMOUserLevelView.h"

@interface EMOSearchUserTableViewCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UIImageView * sexImgView;

/** 等级图标  */
@property (nonatomic, strong) EMOUserLevelView   * charmView;

//贵族
@property (nonatomic, strong) UIImageView   * nobleView;

@property(nonatomic,strong)UIView * lineView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * userNameLab;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMOSearchUserTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = KClearColor;

        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.bgView];

    [self.bgView addSubview:self.roomImgView];

    [self.bgView addSubview:self.titleLab];
    [self.bgView addSubview:self.sexImgView];
    
    [self.bgView addSubview:self.charmView];
    [self.bgView addSubview:self.nobleView];

    [self.bgView addSubview:self.userNameLab];

    [self.bgView addSubview:self.lineView];

}

- (void)setUserModel:(EMOUserInfo *)userModel
{
    _userModel=userModel;

    [self.roomImgView emo_AFImage:userModel.avatar placehoderImage:DEFAULT_USERHEAD];
    self.titleLab.text=KIFISNULL(userModel.nickname);

    self.userNameLab.text = userModel.number > 0? FORMAT(@"靓:%zd",userModel.number) : FORMAT(@"ID:%zd",userModel.user_id);

    if (userModel.sex==1)
    {
        [self.sexImgView setImage:IMAGE(@"性别男")];
    }else
    {
        [self.sexImgView setImage:IMAGE(@"性别女")];
    }
    self.charmView.levelUrl=userModel.level_info.icon_url;
    self.charmView.levelNum=userModel.level_info.level;
    [self.nobleView emo_AFImage:userModel.nobel_info.icon_url placehoderImage:@" "];

    [self setUILayout];

}


-(void)setUILayout
{
    self.bgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView, 0)
    .rightSpaceToView(self.contentView, 0)
    .bottomSpaceToView(self.contentView, 0);

    self.roomImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 18)
    .topSpaceToView(self.bgView, 25)
    .widthIs(46)
    .heightIs(46);
    self.roomImgView.cornerRadius=5;

    
    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 15)
    .topSpaceToView(self.bgView, 25)
    .heightIs(24);
    
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:150];
    
    self.sexImgView.sd_resetLayout
    .leftSpaceToView(self.titleLab, 15)
    .centerYEqualToView(self.titleLab)
    .widthIs(14)
    .heightIs(14);

    self.charmView.sd_resetLayout
    .leftSpaceToView(self.sexImgView, 10)
    .centerYEqualToView(self.titleLab)
    .widthIs(45)
    .heightIs(17);
    
    self.nobleView.sd_resetLayout
    .leftSpaceToView(self.charmView, 10)
    .centerYEqualToView(self.titleLab)
    .widthIs(25)
    .heightIs(20);


    self.sexImgView.sd_resetLayout
    .leftSpaceToView(self.titleLab, 15)
    .centerYEqualToView(self.titleLab)
    .widthIs(14)
    .heightIs(14);


    
    self.userNameLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 15)
    .bottomSpaceToView(self.bgView, 20)
    .heightIs(20);

    [self.userNameLab setSingleLineAutoResizeWithMaxWidth:200];
    
    
    self.lineView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .bottomEqualToView(self.bgView)
    .heightIs(.5);
    

}
- (UIImageView *)roomImgView
{
    if (!_roomImgView)
    {
        _roomImgView =[UIImageView new];
        _roomImgView.contentMode=UIViewContentModeScaleAspectFill;
        _roomImgView.clipsToBounds=YES;
    }
    return _roomImgView;
}
- (UIImageView *)nobleView
{
    if (!_nobleView)
    {
        _nobleView =[UIImageView new];
        _nobleView.contentMode=UIViewContentModeScaleAspectFit;
        _nobleView.clipsToBounds=YES;
    }
    return _nobleView;
}
- (EMOUserLevelView *)charmView
{
    if (!_charmView)
    {
        _charmView =[EMOUserLevelView new];
    }
    return _charmView;
}
- (UIImageView *)sexImgView
{
    if (!_sexImgView)
    {
        _sexImgView =[UIImageView new];
        _sexImgView.contentMode=UIViewContentModeScaleAspectFill;
        _sexImgView.clipsToBounds=YES;
    }
    return _sexImgView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)userNameLab
{
    if (!_userNameLab)
    {
        _userNameLab=[UILabel labelWithFont:PFSCMedium(10) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
    }
    return _userNameLab;
}

- (UIButton *)numBtn
{
    if (!_numBtn)
    {
        _numBtn=[UIButton buttonWithTitle:@"" titleColor:@"#333333" font:PFSCRegular(10)];
        [_numBtn setImage:IMAGE(@"fire") forState:UIControlStateNormal];
        
        [_numBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:5];
    }
    return _numBtn;
}
- (UIView *)lineView
{
    if (!_lineView)
    {
        _lineView=[UIView new];
        _lineView.backgroundColor=FCOLOR(@"#F6F7F9");
    }
    return _lineView;
}
- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=WhiteColor;
    }
    return _bgView;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}


@end
