//
//  EMOMineFamilyPeopleCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/9/6.
//

#import "EMOMineFamilyPeopleCell.h"

@interface EMOMineFamilyPeopleCell ()


@property(nonatomic,strong)UIImageView * avatarImgView;


@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel * titleLab;


@end

@implementation EMOMineFamilyPeopleCell
- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.avatarImgView];
    [self.contentView addSubview:self.iconImgView];
    [self.contentView addSubview:self.titleLab];
    self.avatarImgView.frame = FRAME(0, 0, 60, 60);
    self.avatarImgView.cornerRadius=30;
    self.iconImgView.frame = FRAME(9, 45, 44, 17);
    self.titleLab.frame = FRAME(0, 60, 60, 20);

}
- (void)setModel:(EMOFamilyUserModel *)model
{
    _model=model;
    
    [self.iconImgView setHidden:self.sd_indexPath.row==0?NO:YES];
    [self.avatarImgView emo_AFImage:model.avatar placehoderImage:@" "];
    self.titleLab.text=model.nickname;

}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#666666" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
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
- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        [_iconImgView setImage:IMAGE(@"EMO_Family_Host")];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}


@end
