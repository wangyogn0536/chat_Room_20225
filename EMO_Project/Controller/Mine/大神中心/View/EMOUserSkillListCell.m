//
//  EMOUserSkillListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOUserSkillListCell.h"

#import "EMOSkillModel.h"

@interface EMOUserSkillListCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UIImageView * unitImgView;
@property(nonatomic,strong)UILabel * moneyLab;

@property(nonatomic,strong)UIButton * rightBtn;

@end

@implementation EMOUserSkillListCell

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
    [self.bgView addSubview:self.iconImgView];
    [self.bgView addSubview:self.titleLab];
    [self.bgView addSubview:self.contentLab];
    [self.bgView addSubview:self.unitImgView];
    [self.bgView addSubview:self.moneyLab];
    [self.bgView addSubview:self.rightBtn];

}
-(void)setupViewsLayout
{

    self.bgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(10, 15, 0, 15));
    self.bgView.cornerRadius=10;

    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 20)
    .topSpaceToView(self.bgView, 10)
    .heightIs(83)
    .widthIs(90);
    
    self.iconImgView.cornerRadius=7;
    
    self.titleLab.sd_resetLayout
    .topEqualToView(self.iconImgView)
    .leftSpaceToView(self.iconImgView, 15)
    .rightSpaceToView(self.bgView, 15)
    .heightRatioToView(self.iconImgView, .33);

    self.contentLab.sd_resetLayout
    .topSpaceToView(self.titleLab, 0)
    .leftSpaceToView(self.iconImgView, 15)
    .rightSpaceToView(self.bgView, 15)
    .heightRatioToView(self.iconImgView, .33);

    
    self.rightBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 15)
    .bottomSpaceToView(self.bgView, 10)
    .heightIs(33)
    .widthIs(73);
    self.rightBtn.circle=YES;

    self.unitImgView.sd_resetLayout
    .centerYEqualToView(self.rightBtn)
    .leftSpaceToView(self.iconImgView, 20)
    .heightIs(13)
    .widthEqualToHeight();


    self.moneyLab.sd_resetLayout
    .leftSpaceToView(self.unitImgView, 10)
    .centerYEqualToView(self.unitImgView)
    .heightIs(23);
    [self.moneyLab setSingleLineAutoResizeWithMaxWidth:100];

}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    [self setupViewsLayout];

    EMOSkillModel * model =(EMOSkillModel *)dataModel;
    
    [self.iconImgView emo_AFImage:model.skill_url placehoderImage:@""];
    
    self.titleLab.text=model.name;
    self.contentLab.text=KIFISNULL(model.notice);

    self.moneyLab.text=KIFISNULLRTZERO(model.set_price);
    
    if (model.is_freeze)
    {
        [self.rightBtn setTitle:@"已冻结" forState:0];
        self.rightBtn.enabled=NO;
        self.rightBtn.alpha=.4;
    }else
    {
        [self.rightBtn setTitle:@"技能设置" forState:0];
        self.rightBtn.enabled=YES;
        self.rightBtn.alpha=1;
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
- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}


- (UILabel *)moneyLab
{
    if (!_moneyLab)
    {
        _moneyLab=[UILabel labelWithFont:PFSCMedium(21) textColor:@"#FF6080" textAlignment:NSTextAlignmentLeft];
        _moneyLab.text=@"0";
    }
    return _moneyLab;
}
- (UIImageView *)unitImgView
{
    if (!_unitImgView)
    {
        _unitImgView =[UIImageView new];
        [_unitImgView setImage:IMAGE(@"mine_jb")];
        _unitImgView.contentMode=UIViewContentModeScaleAspectFill;
        _unitImgView.clipsToBounds=YES;
    }
    return _unitImgView;

}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn=[UIButton buttonWithTitle:@"技能设置" titleColor:@"#FFFFFF" font:PFSCRegular(12)];
        [_rightBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock(weakSelf.sd_indexPath);
            }
        }];
    }
    return _rightBtn;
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
