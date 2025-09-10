//
//  EMOLiveRoomRightRecommentCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOLiveRoomRightRecommentCell.h"

#import "EMORoomTagImageView.h"

@interface EMOLiveRoomRightRecommentCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UIImageView * userAvatarView;

@property(nonatomic,strong)EMORoomTagImageView * iconImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * userNameLab;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMOLiveRoomRightRecommentCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = KClearColor;

        
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, 200)];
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

    self.roomImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .topSpaceToView(self.bgView, 0)
    .widthIs(73)
    .heightIs(73);
    self.roomImgView.cornerRadius=10;

    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 5)
    .topSpaceToView(self.bgView, 5)
    .rightSpaceToView(self.bgView, 5)
    .autoHeightRatio(0);

    [self.titleLab setMaxNumberOfLinesToShow:0];

    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 5)
    .topSpaceToView(self.titleLab, 7)
    .rightSpaceToView(self.bgView, 5)
    .heightIs(16);


    self.userAvatarView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 5)
    .topSpaceToView(self.iconImgView, 10)
    .heightIs(16)
    .widthIs(16);
    self.userAvatarView.circle=YES;
    
    self.userNameLab.sd_resetLayout
    .leftSpaceToView(self.userAvatarView, 5)
    .centerYEqualToView(self.userAvatarView)
    .heightIs(20);

    [self.userNameLab setSingleLineAutoResizeWithMaxWidth:90];
    
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 5)
    .centerYEqualToView(self.userAvatarView)
    .heightIs(20)
    .widthIs(35+numW);
    [self.bgView setupAutoHeightWithBottomViewsArray:@[self.roomImgView,self.userAvatarView] bottomMargin:0];
    
    self.bgView.cornerRadius=10;

    [self setupAutoHeightWithBottomView:self.bgView bottomMargin:10];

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
        _titleLab=[UILabel labelWithFont:PFSCBold(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)userNameLab
{
    if (!_userNameLab)
    {
        _userNameLab=[UILabel labelWithFont:PFSCMedium(10) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    }
    return _userNameLab;
}

- (UIButton *)numBtn
{
    if (!_numBtn)
    {
        _numBtn=[UIButton buttonWithTitle:@"" titleColor:@"#FFFFFF" font:PFSCRegular(10)];
        [_numBtn setImage:IMAGE(@"myfire") forState:UIControlStateNormal];
        
        [_numBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:2];
    }
    return _numBtn;
}
- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=FCOLOR(@"#504E5F");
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
