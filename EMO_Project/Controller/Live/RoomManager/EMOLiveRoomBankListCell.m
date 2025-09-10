//
//  EMOLiveRoomBankListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import "EMOLiveRoomBankListCell.h"

#import "EMOUserLevelView.h"

@interface EMOLiveRoomBankListCell ()

@property(nonatomic,strong)UILabel * sortLab;

@property(nonatomic,strong)UIImageView * sortImgView;

@property(nonatomic,strong)UILabel * nameLab;

@property(nonatomic,strong)UIImageView * avatarImgView;

@property(nonatomic,strong)EMOUserLevelView * leverImgView;

@property(nonatomic,strong)UIImageView * juewImgView;

@property(nonatomic,strong)UILabel * numLab;

@end

@implementation EMOLiveRoomBankListCell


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
    [self.contentView addSubview:self.leverImgView];
    [self.contentView addSubview:self.juewImgView];
    [self.contentView addSubview:self.numLab];

}

-(void)setDataModel:(EMOBaseModel *)dataModel
{
    [self setupUiLayout];
    
    self.sortLab.text=FORMAT(@"%ld",self.sd_indexPath.row+1);

    if ([dataModel isMemberOfClass:[EMORoomRankModel class]])
    {
        EMORoomRankModel * rankModel =(EMORoomRankModel *)dataModel;

        [self.avatarImgView sd_setImageWithURL:[NSURL URLWithString:rankModel.avatar] placeholderImage:IMAGE(@"jing_boy_avatar_selected")];
        self.nameLab.text=rankModel.nickname;
        
        if (self.sd_indexPath.row < 3)
        {
            self.leverImgView.hidden = NO;
            self.leverImgView.levelUrl = rankModel.level.icon_url;
            self.leverImgView.levelNum=rankModel.level.level;
        }else{
            self.leverImgView.hidden = YES;
        }

        self.numLab.text=FORMAT(@"贡献值 %ld",(long)rankModel.total_num);
    }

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
    .topEqualToView(self.avatarImgView)
    .heightRatioToView(self.avatarImgView, .5);
    
    [self.nameLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];
    
    self.leverImgView.sd_resetLayout
    .leftSpaceToView(self.avatarImgView, 15)
    .topSpaceToView(self.nameLab, 0)
    .heightIs(17)
    .widthIs(45);

    self.juewImgView.sd_resetLayout
    .leftSpaceToView(self.leverImgView, 15)
    .centerYEqualToView(self.leverImgView)
    .heightIs(15)
    .widthIs(15);
    
    self.numLab.sd_resetLayout
    .rightSpaceToView(self.contentView, 20)
    .centerYEqualToView(self.avatarImgView)
    .heightIs(20);
    [self.numLab setSingleLineAutoResizeWithMaxWidth:150];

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
        _nameLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _nameLab;
}

- (EMOUserLevelView *)leverImgView
{
    if (!_leverImgView)
    {
        _leverImgView =[EMOUserLevelView new];
    }
    return _leverImgView;
}
- (UIImageView *)juewImgView
{
    if (!_juewImgView)
    {
        _juewImgView =[UIImageView new];
        _juewImgView.contentMode=UIViewContentModeScaleAspectFill;
        _juewImgView.clipsToBounds=YES;
    }
    return _juewImgView;
}

- (UILabel *)numLab
{
    if (!_numLab)
    {
        _numLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _numLab;
}

@end
