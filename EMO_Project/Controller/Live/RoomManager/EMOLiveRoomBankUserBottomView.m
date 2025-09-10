//
//  EMOLiveRoomBankUserBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import "EMOLiveRoomBankUserBottomView.h"

@interface EMOLiveRoomBankUserBottomView ()

@property(nonatomic,strong)UILabel * sortLab;

@property(nonatomic,strong)UIImageView * avatarImgView;

@property(nonatomic,strong)UILabel * nameLab;

@property(nonatomic,strong)UILabel * numLab;

@end

@implementation EMOLiveRoomBankUserBottomView


-(instancetype)init
{
    if (self =[super init])
    {
        self.backgroundColor=FCOLOR(@"#958CFD");
        
        [self setupUI];
    }
    return self;
}
- (void)setUserRankModel:(EMORoomRankModel *)userRankModel
{
    _userRankModel =userRankModel;
    
    self.sortLab.text=FORMAT(@"%ld",userRankModel.number);

    [self.avatarImgView sd_setImageWithURL:[NSURL URLWithString:userRankModel.avatar] placeholderImage:IMAGE(@"jing_boy_avatar_selected")];
    
    self.nameLab.text=userRankModel.nickname;

    self.numLab.text=FORMAT(@"贡献值 %ld",(long)userRankModel.total_num);

}
-(void)setupUI
{
    [self addSubview:self.sortLab];
    [self addSubview:self.avatarImgView];
    [self addSubview:self.nameLab];
    [self addSubview:self.numLab];
    
    self.avatarImgView.sd_resetLayout
    .leftSpaceToView(self, 52)
    .topSpaceToView(self, 10)
    .heightIs(48)
    .widthIs(48);
    self.avatarImgView.circle=YES;

    self.sortLab.sd_resetLayout
    .leftSpaceToView(self, 15)
    .centerYEqualToView(self.avatarImgView)
    .heightIs(20)
    .widthIs(30);
    
//    self.sortImgView.sd_resetLayout
//    .leftSpaceToView(self.contentView, 15)
//    .centerYEqualToView(self.contentView)
//    .heightIs(21)
//    .widthIs(26);

    self.nameLab.sd_resetLayout
    .leftSpaceToView(self.avatarImgView, 15)
    .centerYEqualToView(self.avatarImgView)
    .heightIs(30);
    
    [self.nameLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];
    
    
    self.numLab.sd_resetLayout
    .rightSpaceToView(self, 20)
    .centerYEqualToView(self.avatarImgView)
    .heightIs(20);
    [self.numLab setSingleLineAutoResizeWithMaxWidth:150];

}

- (UILabel *)sortLab
{
    if (!_sortLab)
    {
        _sortLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _sortLab;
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

- (UILabel *)numLab
{
    if (!_numLab)
    {
        _numLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _numLab;
}

@end
