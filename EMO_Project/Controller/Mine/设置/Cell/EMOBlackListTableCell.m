//
//  EMOBlackListTableCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOBlackListTableCell.h"

@interface EMOBlackListTableCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *idLab;
@property (weak, nonatomic) IBOutlet UIView *ageView;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;
@property (weak, nonatomic) IBOutlet UILabel *ageLab;


@end

@implementation EMOBlackListTableCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)cellDataObj:(EMOUserInfoModel *)model{
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = model.nickname;
    _ageImg.image = model.sex==1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");
    self.idLab.text = model.number? FORMAT(@"ID:%zd",model.number):FORMAT(@"ID:%zd",model.user_id);

}


- (IBAction)deleteAction:(UIButton *)sender {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
        [self.delegate _tableviewSelect:self index:0];
    }
}

@end
