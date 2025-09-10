//
//  EMOUserDetailCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOUserDetailCell.h"

@interface EMOUserDetailCell ()

@property (weak, nonatomic) IBOutlet UILabel *ageLab;
@property (weak, nonatomic) IBOutlet UILabel *xingzuoLab;
@property (weak, nonatomic) IBOutlet UILabel *birthDayLab;

@end

@implementation EMOUserDetailCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)cellDataObj:(EMOUserInfoModel *)model{
    
    _ageLab.text = IntToString(model.age);
    _xingzuoLab.text = model.city? model.city:@"未知";
    _birthDayLab.text = model.birth;
    
}

@end
