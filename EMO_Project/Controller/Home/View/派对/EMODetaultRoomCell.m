//
//  EMODetaultRoomCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMODetaultRoomCell.h"


@interface EMODetaultRoomCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * roomImgView;


@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * roomIdLab;

@property(nonatomic,strong)UILabel * userNameLab;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMODetaultRoomCell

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
    [self.bgView addSubview:self.roomIdLab];
    
    [self.bgView addSubview:self.userNameLab];

    [self.bgView addSubview:self.numBtn];

    
}

-(void)setDataModel:(EMOBaseModel *)dataModel
{

    if ([dataModel isMemberOfClass:[EMOHomeRoomModel class]])
    {
        EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;
        [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@""];
        self.titleLab.text=KIFISNULL(model.room_name);
        if (!KStringIsNull(model.nickname))
        {
            self.userNameLab.text=FORMAT(@"房主:%@",model.nickname);
        }
        self.roomIdLab.text = model.number > 0? FORMAT(@"靓:%zd",model.number) : FORMAT(@"ID:%zd",model.room_id);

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
    .leftSpaceToView(self.bgView, 10)
    .topSpaceToView(self.bgView, 10)
    .widthIs(106)
    .heightIs(85);
    self.roomImgView.cornerRadius=4;

    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 20)
    .topSpaceToView(self.bgView, 10)
    .rightSpaceToView(self.bgView, 30)
    .autoHeightRatio(0);

    [self.titleLab setMaxNumberOfLinesToShow:0];
    
    self.userNameLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 20)
    .centerYEqualToView(self.roomImgView)
    .heightIs(20);

    [self.userNameLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];
    
    self.roomIdLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 20)
    .bottomEqualToView(self.roomImgView)
    .heightIs(18);

    [self.roomIdLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 10)
    .bottomEqualToView(self.roomImgView)
    .heightIs(20)
    .widthIs(15+numW);
    [self.bgView setupAutoHeightWithBottomViewsArray:@[self.roomImgView] bottomMargin:10];
    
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

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)roomIdLab
{
    if (!_roomIdLab)
    {
        _roomIdLab=[UILabel labelWithFont:PFSCMedium(11) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
    }
    return _roomIdLab;
}


- (UILabel *)userNameLab
{
    if (!_userNameLab)
    {
        _userNameLab=[UILabel labelWithFont:PFSCMedium(11) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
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
