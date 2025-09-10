//
//  EMOSkillCenterCollectionCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOSkillCenterCollectionCell.h"

@interface EMOSkillCenterCollectionCell ()


@property(nonatomic,strong)UIImageView * iconImageView;

@property (nonatomic, strong) UILabel * titleLab;

@end

@implementation EMOSkillCenterCollectionCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.contentView.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}

-(void)setupViews
{
    [self.contentView addSubview:self.iconImageView];
    [self.contentView addSubview:self.titleLab];

    self.iconImageView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 00, 28, 0));
    self.iconImageView.cornerRadius=10;
    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.contentView, 5)
    .rightSpaceToView(self.contentView, 5)
    .bottomSpaceToView(self.contentView, 0)
    .heightIs(28);
    
}

- (void)setModel:(EMOSkillModel *)model
{
    [self.iconImageView emo_AFImage:model.skill_url placehoderImage:@""];
    [self.titleLab setText:KIFISNULL(model.name)];

}
- (UIImageView *)iconImageView
{
    if (!_iconImageView)
    {
        _iconImageView =[UIImageView new];
        _iconImageView.contentMode=UIViewContentModeScaleAspectFill;

        _iconImageView.clipsToBounds=YES;
    }
    return _iconImageView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#666666" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}

@end
