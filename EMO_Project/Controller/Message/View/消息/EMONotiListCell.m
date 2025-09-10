//
//  EMONotiListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMONotiListCell.h"

@interface EMONotiListCell ()

@property(nonatomic,strong)UILabel * timeLab;

@property(nonatomic,strong)UIView * bgView;


@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;


@property(nonatomic,strong)UIView * detailView;

@property(nonatomic,strong)UIView * lineView;

@property(nonatomic,strong)UILabel * detailLab;

@property(nonatomic,strong)UIImageView * arrowImageView;

@end

@implementation EMONotiListCell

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
    
    [self.bgView addSubview:self.titleLab];
    [self.bgView addSubview:self.contentLab];
    [self.bgView addSubview:self.detailView];
    
    [self.detailView addSubview:self.lineView];
    [self.detailView addSubview:self.detailLab];
    [self.detailView addSubview:self.arrowImageView];

}
- (void)setModel:(EMOSystemModel *)model
{
    self.titleLab.text=model.title;
    self.contentLab.text=model.content;
    self.timeLab.text=model.created_at;
    
    self.timeLab.sd_resetLayout
    .rightSpaceToView(self.contentView, 0)
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView,0)
    .heightIs(30);

    self.bgView.sd_resetLayout
    .rightSpaceToView(self.contentView, 15)
    .leftSpaceToView(self.contentView, 15)
    .topSpaceToView(self.timeLab,0);
    
    self.titleLab.sd_resetLayout
    .topSpaceToView(self.bgView,10)
    .leftSpaceToView(self.bgView, 15)
    .rightSpaceToView(self.bgView, 15)
    .autoHeightRatio(0);
    [self.titleLab setMaxNumberOfLinesToShow:0];

    self.contentLab.sd_resetLayout
    .topSpaceToView(self.titleLab,10)
    .leftSpaceToView(self.bgView, 15)
    .rightSpaceToView(self.bgView, 15)
    .autoHeightRatio(0);
    [self.contentLab setMaxNumberOfLinesToShow:0];


    self.lineView.sd_resetLayout
    .rightSpaceToView(self.detailView, 0)
    .leftSpaceToView(self.detailView, 0)
    .topSpaceToView(self.contentLab,15)
    .heightIs(.5);

    if (model.jump_type==0)
    {
        self.detailView.sd_resetLayout
        .rightSpaceToView(self.bgView, 0)
        .leftSpaceToView(self.bgView, 0)
        .topSpaceToView(self.contentLab,15)
        .heightIs(CGFLOAT_MIN);
        self.detailLab.sd_resetLayout
        .centerYEqualToView(self.detailView)
        .leftSpaceToView(self.detailView, 15)
        .heightIs(CGFLOAT_MIN);
        [self.detailLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

        
        self.arrowImageView.sd_resetLayout
        .rightSpaceToView(self.detailView, 15)
        .centerYEqualToView(self.detailView)
        .widthIs(8)
        .heightIs(CGFLOAT_MIN);

    }else
    {
        self.detailView.sd_resetLayout
        .rightSpaceToView(self.bgView, 0)
        .leftSpaceToView(self.bgView, 0)
        .topSpaceToView(self.contentLab,15)
        .heightIs(36);
        self.detailLab.sd_resetLayout
        .centerYEqualToView(self.detailView)
        .leftSpaceToView(self.detailView, 15)
        .heightIs(25);
        [self.detailLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

        
        self.arrowImageView.sd_resetLayout
        .rightSpaceToView(self.detailView, 15)
        .centerYEqualToView(self.detailView)
        .widthIs(8)
        .heightIs(10);

    }
    [self.bgView setupAutoHeightWithBottomView:self.detailView bottomMargin:0];
    self.bgView.cornerRadius=10;
    [self setupAutoHeightWithBottomView:self.bgView bottomMargin:15];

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
- (UIView *)detailView
{
    if (!_detailView)
    {
        _detailView=[UIView new];
        _detailView.backgroundColor=WhiteColor;
        _detailView.clipsToBounds=YES;
    }
    return _detailView;
}
- (UIImageView *)arrowImageView
{
    if (!_arrowImageView)
    {
        _arrowImageView =[UIImageView new];
        _arrowImageView.image=IMAGE(@"mine_arrow");
        _arrowImageView.contentMode=UIViewContentModeScaleAspectFit;
        _arrowImageView.clipsToBounds=YES;
    }
    return _arrowImageView;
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
        _contentLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}
- (UILabel *)detailLab
{
    if (!_detailLab)
    {
        _detailLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#666666" textAlignment:NSTextAlignmentCenter];
        _detailLab.text=@"查看详情";
    }
    return _detailLab;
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
