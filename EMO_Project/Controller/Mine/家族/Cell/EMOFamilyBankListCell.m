//
//  EMOFamilyBankListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import "EMOFamilyBankListCell.h"

//#import "EMOUserLevelView.h"

@interface EMOFamilyBankListCell ()

@property(nonatomic,strong)UILabel * sortLab;

@property(nonatomic,strong)UIImageView * sortImgView;

@property(nonatomic,strong)UILabel * nameLab;

@property(nonatomic,strong)UIImageView * avatarImgView;

//@property(nonatomic,strong)EMOUserLevelView * leverImgView;
//
//@property(nonatomic,strong)UIImageView * juewImgView;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMOFamilyBankListCell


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
    [self.contentView addSubview:self.sortImgView];

    [self.contentView addSubview:self.avatarImgView];
    [self.contentView addSubview:self.nameLab];
//    [self.contentView addSubview:self.leverImgView];
//    [self.contentView addSubview:self.juewImgView];
    [self.contentView addSubview:self.numBtn];

}

-(void)setDataModel:(EMOBaseModel *)dataModel
{
    
    self.sortLab.text=FORMAT(@"%ld",self.sd_indexPath.row+1);

    if ([dataModel isMemberOfClass:[EMOHomeRoomModel class]])
    {
        EMOHomeRoomModel * rankModel =(EMOHomeRoomModel *)dataModel;

        [self.avatarImgView sd_setImageWithURL:[NSURL URLWithString:rankModel.cover_url] placeholderImage:IMAGE(@"jing_boy_avatar_selected")];
        self.nameLab.text=rankModel.name;
        
        [self.numBtn setTitle: IntToString(rankModel.heat) forState:0];
    }

    [self setupUiLayout];

}

-(void)setupUiLayout
{
    self.avatarImgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 52)
    .topSpaceToView(self.contentView, 20)
    .heightIs(48)
    .widthIs(48);
    self.avatarImgView.circle=YES;

    self.sortLab.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .centerYEqualToView(self.avatarImgView)
    .heightIs(20)
    .widthIs(30);
    
    self.sortImgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .centerYEqualToView(self.avatarImgView)
    .heightIs(21)
    .widthIs(26);
    
    

    self.nameLab.sd_resetLayout
    .leftSpaceToView(self.avatarImgView, 15)
    .centerYEqualToView(self.avatarImgView)
    .heightRatioToView(self.avatarImgView, .5);
    
    [self.nameLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];
    
//    self.leverImgView.sd_resetLayout
//    .leftSpaceToView(self.avatarImgView, 15)
//    .topSpaceToView(self.nameLab, 0)
//    .heightIs(17)
//    .widthIs(45);
//
//    self.juewImgView.sd_resetLayout
//    .leftSpaceToView(self.leverImgView, 15)
//    .centerYEqualToView(self.leverImgView)
//    .heightIs(15)
//    .widthIs(15);
    
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.contentView, 20)
    .centerYEqualToView(self.avatarImgView)
    .heightIs(20)
    .widthIs(35+numW);

}

#pragma mark lazy
- (UIButton *)numBtn
{
    if (!_numBtn)
    {
        _numBtn=[UIButton buttonWithTitle:@"0" titleColor:@"#F1BBFF" font:PFSCRegular(12)];
        [_numBtn setImage:IMAGE(@"myfire") forState:UIControlStateNormal];
        
        [_numBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:2];
    }
    return _numBtn;
}

- (UILabel *)sortLab
{
    if (!_sortLab)
    {
        _sortLab=[UILabel labelWithFont:PFSCRegular(18) textColor:@"#000000" textAlignment:NSTextAlignmentCenter];
    }
    return _sortLab;
}
- (UIImageView *)sortImgView
{
    if (!_sortImgView)
    {
        _sortImgView =[UIImageView new];
        _sortImgView.contentMode=UIViewContentModeScaleAspectFill;
        _sortImgView.clipsToBounds=YES;
    }
    return _sortImgView;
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
        _nameLab=[UILabel labelWithFont:PFSCRegular(16) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _nameLab;
}

//- (EMOUserLevelView *)leverImgView
//{
//    if (!_leverImgView)
//    {
//        _leverImgView =[EMOUserLevelView new];
//    }
//    return _leverImgView;
//}
//- (UIImageView *)juewImgView
//{
//    if (!_juewImgView)
//    {
//        _juewImgView =[UIImageView new];
//        _juewImgView.contentMode=UIViewContentModeScaleAspectFill;
//        _juewImgView.clipsToBounds=YES;
//    }
//    return _juewImgView;
//}


@end
