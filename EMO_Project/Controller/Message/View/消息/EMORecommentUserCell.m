//
//  EMORecommentUserCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMORecommentUserCell.h"

#import "EMORecomentUserModel.h"

@interface EMORecommentUserCell ()

@property(nonatomic,strong)UILabel * timeLab;

@property(nonatomic,strong)UIView * bgView;
@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UIImageView * sexImgView;

@property(nonatomic,strong)UIImageView * addressImgView;

@property(nonatomic,strong)UILabel * addressLab;

@property(nonatomic,strong)UILabel * signLab;

@property(nonatomic,strong)UILabel * receiveLab;

@end

@implementation EMORecommentUserCell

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
    [self.contentView addSubview:self.timeLab];
    [self.contentView addSubview:self.bgView];
    [self.bgView addSubview:self.userImgView];
    [self.bgView addSubview:self.titleLab];
    [self.bgView addSubview:self.sexImgView];
    [self.bgView addSubview:self.addressLab];
    [self.bgView addSubview:self.addressImgView];
    [self.bgView addSubview:self.signLab];
    [self.bgView addSubview:self.receiveLab];

}
-(void)setupViewsLayout
{
    self.timeLab.sd_resetLayout
    .rightSpaceToView(self.contentView, 0)
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView,10)
    .heightIs(30);

    self.bgView.sd_resetLayout
    .rightSpaceToView(self.contentView, 15)
    .leftSpaceToView(self.contentView, 15)
    .topSpaceToView(self.timeLab,0)
    .heightIs(90);
    self.bgView.cornerRadius=10;

    self.userImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 15)
    .centerYEqualToView(self.bgView)
    .heightIs(50)
    .widthEqualToHeight();
    
    self.userImgView.cornerRadius=25;
    
    self.titleLab.sd_resetLayout
    .topEqualToView(self.userImgView)
    .leftSpaceToView(self.userImgView, 15)
    .widthIs(17)
    .heightIs(20);
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];

    self.sexImgView.sd_resetLayout
    .leftSpaceToView(self.titleLab, 10)
    .centerYEqualToView(self.titleLab)
    .heightIs(12)
    .widthEqualToHeight();

    self.addressImgView.sd_resetLayout
    .leftSpaceToView(self.userImgView, 10)
    .topSpaceToView(self.titleLab, 8)
    .heightIs(8)
    .widthEqualToHeight();

    self.addressLab.sd_resetLayout
    .centerYEqualToView(self.addressImgView)
    .leftSpaceToView(self.addressImgView, 7)
    .heightIs(18);
    [self.addressLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    self.signLab.sd_resetLayout
    .leftSpaceToView(self.userImgView, 10)
    .topSpaceToView(self.addressImgView, 8)
    .heightIs(18);
    [self.signLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    self.receiveLab.sd_resetLayout
    .rightSpaceToView(self.bgView, 15)
    .centerYEqualToView(self.bgView)
    .heightIs(36)
    .widthIs(75);
    
    self.receiveLab.circle=YES;

}
- (void)setModel:(EMORecomentUserModel *)model
{
    _model =model;
    [self setupViewsLayout];
    
    [self.userImgView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    if ([model.sex isEqualToString:@"2"])
    {
        [self.sexImgView setImage:IMAGE(@"性别女")];
    }else
    {
        [self.sexImgView setImage:IMAGE(@"性别男")];
    }
    self.titleLab.text=model.nickname;
    self.addressLab.text=FORMAT(@"%@%@",model.province,model.city);
    if (KStringIsNull(model.province)&&KStringIsNull(model.city)) {
        [self.addressImgView setHidden:YES];
    }else
    {
        [self.addressImgView setHidden:NO];
    }
    self.signLab.text=KIFISNULL(model.note)?@"还没有写上个性签名呢~":model.note;
    
    self.timeLab.text=model.word_time;
    
    if (model.frequency.integerValue>=3)
    {
        self.receiveLab.text=@"已被抢走";
        [self.receiveLab setAlpha:.37];
    }else
    {
        self.receiveLab.text=FORMAT(@"立即抢聊\n（%ld/3）",3-model.frequency.integerValue);
        [self.receiveLab setAlpha:1];
    }
}
    

#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=WhiteColor;

    }
    return _bgView;
}


- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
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

- (UIImageView *)addressImgView
{
    if (!_addressImgView)
    {
        _addressImgView =[UIImageView new];
        [_addressImgView setImage:IMAGE(@"坐标icon")];
        _addressImgView.contentMode=UIViewContentModeScaleAspectFill;
        _addressImgView.clipsToBounds=YES;
    }
    return _addressImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

- (UILabel *)addressLab
{
    if (!_addressLab)
    {
        _addressLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
    }
    return _addressLab;
}
- (UILabel *)receiveLab
{
    if (!_receiveLab)
    {
        _receiveLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _receiveLab.backgroundColor=FCOLOR(@"#916BFE");
        _receiveLab.numberOfLines=2;
        WS(weakSelf);
        [_receiveLab addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (weakSelf.recommentBlock)
            {
                weakSelf.recommentBlock(weakSelf.model, weakSelf.receiveLab.text);
            }
        }];
    }
    return _receiveLab;
}
- (UILabel *)signLab
{
    if (!_signLab)
    {
        _signLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#999999" textAlignment:NSTextAlignmentRight];
    }
    return _signLab;
}

- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#888888" textAlignment:NSTextAlignmentCenter];
    }
    return _timeLab;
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
