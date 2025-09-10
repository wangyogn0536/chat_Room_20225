//
//  EMOSearchFRCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOSearchFRCell.h"

@interface EMOSearchFRCell ()


@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;


@property (weak, nonatomic) IBOutlet UIView *ageView;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;
@property (weak, nonatomic) IBOutlet UILabel *ageLab;

@end

@implementation EMOSearchFRCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)setUserModel:(EMOAccountModel *)userModel{
    
    _titleLab.text = userModel.nickname;
    _detailLab.text = FORMAT(@"ID:%zd",userModel.user_id);
    [_imgView emo_AFImage:userModel.avatar placehoderImage:@" "];
    
    _ageView.backgroundColor = userModel.sex==1? FCOLOR(@"#7E4EF0"):FCOLOR(@"#FF667B");
    _ageImg.image = userModel.sex==1? IMAGE(@"EMO_boy_img_3"):IMAGE(@"EMO_girl_img_1");
    _ageLab.text = IntToString(userModel.age);
}


- (void)setRoomModel:(EMOHomeRoomModel *)roomModel{
    
    _ageView.hidden = YES;
    
    _titleLab.text = roomModel.room_name;
    _detailLab.text = FORMAT(@"ID:%zd",roomModel.room_id);
    [_imgView emo_AFImage:roomModel.cover_url placehoderImage:@" "];
    
}

@end
