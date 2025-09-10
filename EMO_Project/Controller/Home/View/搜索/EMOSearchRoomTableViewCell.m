//
//  EMOSearchRoomTableViewCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOSearchRoomTableViewCell.h"

#import "EMORoomTagImageView.h"

@interface EMOSearchRoomTableViewCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UIView * lineView;

@property(nonatomic,strong)EMORoomTagImageView * iconImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * userNameLab;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMOSearchRoomTableViewCell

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
    [self.bgView addSubview:self.iconImgView];
    
    [self.bgView addSubview:self.userNameLab];

    [self.bgView addSubview:self.numBtn];

    [self.bgView addSubview:self.lineView];

}

- (void)setRoomModel:(EMOHomeRoomModel *)roomModel
{
    _roomModel=roomModel;
    [self setUILayout];

    [self.roomImgView emo_AFImage:roomModel.cover_url placehoderImage:@""];
    self.titleLab.text=KIFISNULL(roomModel.room_name);

    self.userNameLab.text = roomModel.number > 0? FORMAT(@"靓:%zd",roomModel.number) : FORMAT(@"ID:%zd",roomModel.room_id);

    if (!CheckArrayNull(roomModel.label))
    {
        self.iconImgView.listArray=roomModel.label;
    }
    
    [self.numBtn setTitle:roomModel.heat > 10000? FORMAT(@"%.1fw",roomModel.heat/10000.0) : IntToString(roomModel.heat) forState:0];
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 10)
    .centerYEqualToView(self.userNameLab)
    .heightIs(20)
    .widthIs(15+numW);
}


-(void)setUILayout
{
    self.bgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView, 0)
    .rightSpaceToView(self.contentView, 0)
    .bottomSpaceToView(self.contentView, 0);

    self.roomImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 25)
    .topSpaceToView(self.bgView, 25)
    .widthIs(65)
    .heightIs(65);
    
    self.roomImgView.cornerRadius=5;

    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 15)
    .topSpaceToView(self.bgView, 25)
    .rightSpaceToView(self.bgView, 30)
    .heightIs(24);
    
    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 15)
    .centerYEqualToView(self.roomImgView)
    .rightSpaceToView(self.bgView, 15)
    .heightIs(16);


    
    self.userNameLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 15)
    .bottomSpaceToView(self.bgView, 20)
    .heightIs(20);

    [self.userNameLab setSingleLineAutoResizeWithMaxWidth:200];
    
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 10)
    .centerYEqualToView(self.userNameLab)
    .heightIs(20)
    .widthIs(15+numW);
    
    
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
