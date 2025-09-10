//
//  EMOFamilyChildCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/13.
//

#import "EMOFamilyChildCell.h"

@interface EMOFamilyChildCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UIView *ageView;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;
@property (weak, nonatomic) IBOutlet UILabel *ageLab;
@property (weak, nonatomic) IBOutlet UIButton *actionBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMOFamilyUserModel   * model;

@end

@implementation EMOFamilyChildCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    
}

- (void)cellDataObj:(EMOFamilyUserModel *)model{
    
    _model = model;
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = model.nickname;
    _ageView.backgroundColor = model.sex==1? FCOLOR(@"#7E4EF0"):FCOLOR(@"#FF667B");
    _ageImg.image = model.sex==1? IMAGE(@"EMO_boy_img_3"):IMAGE(@"EMO_girl_img_1");
    _ageLab.text = IntToString(model.birth);
    
    
}

- (IBAction)buttonAction:(UIButton *)sender {

    if (self.delegate && [self.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
        [self.delegate _tableviewSelect:_model index:1];
    }

}
- (IBAction)refusedButton:(UIButton *)sender {
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
        [self.delegate _tableviewSelect:_model index:0];
    }
    
}

@end
