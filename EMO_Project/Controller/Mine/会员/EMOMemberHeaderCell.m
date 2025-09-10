//
//  EMOMemberHeaderCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMOMemberHeaderCell.h"

@interface EMOMemberHeaderCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;

@property (strong, nonatomic) UILabel *rightLab;
@property (strong, nonatomic) UILabel *leftLab;

@property (weak, nonatomic) IBOutlet UIImageView *leftView;

@property (strong, nonatomic) UIView *prossBgView;

@property (strong, nonatomic) UIView *prossView;

@property (strong, nonatomic) UILabel *prossValueLab;

@end

@implementation EMOMemberHeaderCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    self.backgroundColor = FCOLOR(@"#FAFAFA");
    
    
    [self.leftView addSubview:self.leftLab];
    [self.leftLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-5);
        make.bottom.mas_equalTo(-1);
        make.height.mas_equalTo(12);
    }];
    
    [self.contentView addSubview:self.prossBgView];
    [self.prossBgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.valueLab.mas_right).offset(10);
        make.centerY.mas_equalTo(self.valueLab);
        make.size.mas_equalTo(SIZE(120, 16));
    }];
    self.prossBgView.cornerRadius=8;
    
    [self.prossBgView addSubview:self.prossView];
    [self.prossView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.centerY.mas_equalTo(self.prossBgView);
        make.size.mas_equalTo(SIZE(0, 16));
    }];

    [self.prossBgView addSubview:self.prossValueLab];
    [self.prossValueLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];

}

- (void)cellDataObj:(EMOUserLevelModel *)model{
    
    if (!model) {
        return;
    }
    [_avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = USER.info.nickname;
//    _valueLab.text = FORMAT(@"经验值：%zd",model.user_exp);
    [_leftView emo_AFImage:model.icon_url placehoderImage:@" "];
//    self.leftLab.text=model.level;
    
    self.prossValueLab.text=FORMAT(@"%zd/%zd",model.user_exp,(model.next_level.exp.integerValue+model.user_exp));
//
    CGFloat progress = model.next_level.exp.integerValue/(model.next_level.exp.integerValue+model.user_exp);

    if (progress>0)
    {
        [self.prossView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(120*progress);
        }];
    }
    
}
- (UILabel *)leftLab
{
    if (!_leftLab)
    {
        _leftLab=[UILabel labelWithFont:PFSCRegular(11) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _leftLab;
}
- (UILabel *)prossValueLab
{
    if (!_prossValueLab)
    {
        _prossValueLab=[UILabel labelWithFont:PFSCMedium(10) textColor:@"#6A3FE3" textAlignment:NSTextAlignmentCenter];
    }
    return _prossValueLab;
}

- (UIView *)prossView
{
    if (!_prossView)
    {
        _prossView=[UIView new];
        _prossView.backgroundColor=FCOLOR(@"#916BFE");
    }
    return _prossView;
}

- (UIView *)prossBgView
{
    if (!_prossBgView)
    {
        _prossBgView=[UIView new];
        _prossBgView.backgroundColor=FCOLOR(@"#CFC4ED");
    }
    return _prossBgView;
}


@end
