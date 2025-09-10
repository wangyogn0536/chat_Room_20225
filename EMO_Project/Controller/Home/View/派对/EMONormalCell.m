//
//  EMONormalCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMONormalCell.h"

#import "EMORoomTagImageView.h"

@interface EMONormalCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * bgImgView;

@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UIImageView * userAvatarView;

@property(nonatomic,strong)EMORoomTagImageView * iconImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * userNameLab;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMONormalCell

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
    [self.bgView addSubview:self.bgImgView];

    [self.bgView addSubview:self.roomImgView];

    [self.bgView addSubview:self.titleLab];
    [self.bgView addSubview:self.iconImgView];
    
    [self.bgView addSubview:self.userAvatarView];
    [self.bgView addSubview:self.userNameLab];
    [self.bgView addSubview:self.numBtn];
    
}

-(void)setDataModel:(EMOBaseModel *)dataModel
{

    if ([dataModel isMemberOfClass:[EMORoomsModel class]])
    {
        EMORoomsModel * model =(EMORoomsModel *)dataModel;
        [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@""];
        [self.userAvatarView emo_AFImage:model.creater.avatar placehoderImage:DEFAULT_USERHEAD];
        self.titleLab.text=KIFISNULL(model.room_name);
        self.userNameLab.text=KIFISNULL(model.creater.nickname);

        if (!CheckArrayNull(model.label))
        {
            self.iconImgView.listArray=model.label;
        }
        
        [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];

        CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                        font:self.numBtn.titleLabel.font];
        self.numBtn.sd_resetLayout
        .rightSpaceToView(self.bgView, 10)
        .centerYEqualToView(self.userAvatarView)
        .heightIs(20)
        .widthIs(15+numW);

    }else if ([dataModel isMemberOfClass:[EMOHomeRoomModel class]])
    {
        EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;
        [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@""];
        [self.userAvatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
        self.titleLab.text=KIFISNULL(model.room_name);
        self.userNameLab.text=KIFISNULL(model.nickname);
        if (!KStringIsNull(model.label_url))
        {
            NSArray * labArr =[model.label_url componentsSeparatedByString:@","];
            self.iconImgView.listArray=labArr;
        }
        [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];
    }
    [self setUILayout];
}


-(void)setUILayout
{
    self.bgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .topSpaceToView(self.contentView, 10)
    .rightSpaceToView(self.contentView, 15);

    self.bgImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .topSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .heightIs(80);

    self.roomImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 5)
    .topSpaceToView(self.bgView, 5)
    .widthIs(70)
    .heightIs(70);
    self.roomImgView.cornerRadius=35;

    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 10)
    .topSpaceToView(self.bgView, 10)
    .rightSpaceToView(self.bgView, 10)
    .autoHeightRatio(0);

    [self.titleLab setMaxNumberOfLinesToShow:0];

    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 10)
    .topSpaceToView(self.titleLab, 0)
    .rightSpaceToView(self.bgView, 15)
    .heightIs(20);


    self.userAvatarView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 10)
    .topSpaceToView(self.iconImgView, 0)
    .heightIs(20)
    .widthIs(20);
    self.userAvatarView.circle=YES;
    
    self.userNameLab.sd_resetLayout
    .leftSpaceToView(self.userAvatarView, 3)
    .centerYEqualToView(self.userAvatarView)
    .heightIs(20);

    [self.userNameLab setSingleLineAutoResizeWithMaxWidth:70];
    
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 10)
    .bottomEqualToView(self.roomImgView)
    .heightIs(20)
    .widthIs(15+numW);
    [self.bgView setupAutoHeightWithBottomViewsArray:@[self.bgImgView,self.userAvatarView] bottomMargin:0];
    
    self.bgView.cornerRadius=10;

    [self setupAutoHeightWithBottomView:self.bgView bottomMargin:0];

}
- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
        _bgImgView =[UIImageView new];
        _bgImgView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImgView.clipsToBounds=YES;
        [_bgImgView setImage:IMAGE(@"lycellbk")];
    }
    return _bgImgView;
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
- (UIImageView *)userAvatarView
{
    if (!_userAvatarView)
    {
        _userAvatarView =[UIImageView new];
        _userAvatarView.contentMode=UIViewContentModeScaleAspectFill;
        _userAvatarView.clipsToBounds=YES;
    }
    return _userAvatarView;
}
- (EMORoomTagImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[EMORoomTagImageView new];
    }
    return _iconImgView;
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
        _numBtn=[UIButton buttonWithTitle:@"" titleColor:@"#FF7E7A" font:PFSCRegular(14)];
        [_numBtn setImage:IMAGE(@"fire") forState:UIControlStateNormal];
        
        [_numBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:5];
    }
    return _numBtn;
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
