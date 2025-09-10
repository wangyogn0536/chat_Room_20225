//
//  EMORoomUserListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/13.
//

#import "EMORoomUserListCell.h"

@interface EMORoomUserListCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *idLab;
@property (weak, nonatomic) IBOutlet UIView *ageView;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;

@property (weak, nonatomic) IBOutlet UIButton *label_1;
@property (weak, nonatomic) IBOutlet UIButton *label_2;
@property (weak, nonatomic) IBOutlet UIImageView *charmView;

@end

@implementation EMORoomUserListCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}


- (void)cellDataObj:(EMOUserInfo *)model{
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = model.nickname;
    
    _ageImg.image = model.sex==1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");

    _idLab.text = model.number? FORMAT(@"ID:%zd",model.number) : FORMAT(@"ID:%zd",model.user_id);
    
    _label_1.hidden = YES;
    _label_2.hidden = YES;

    if (model.is_manager) {
        
        if (model.is_manager == 2) {
            _label_1.hidden = NO;
            [_label_1 setTitle:@"房主" forState:0];
            [_label_1 setBackgroundImage:IMAGE(@"EMO_room_img_26") forState:0];
            
        }else if (model.wheat > 0){
            
            _label_1.hidden = NO;
            [_label_1 setTitle:FORMAT(@"%zd麦",model.wheat) forState:0];
            [_label_1 setBackgroundImage:IMAGE(@"EMO_room_img_28") forState:0];
            
            _label_2.hidden = NO;
            [_label_2 setTitle:@"主持" forState:0];
            [_label_2 setBackgroundImage:IMAGE(@"EMO_room_img_27") forState:0];
            
        }else if (model.wheat == 0){
            _label_1.hidden = NO;
            [_label_1 setTitle:@"主持" forState:0];
            [_label_1 setBackgroundImage:IMAGE(@"EMO_room_img_27") forState:0];
        }
        
    }else{
        
        if (model.wheat > 0){
            
            _label_1.hidden = NO;
            [_label_1 setTitle:FORMAT(@"%zd麦",model.wheat) forState:0];
            [_label_1 setBackgroundImage:IMAGE(@"EMO_room_img_28") forState:0];

        }
        
    }
    
    [_charmView emo_AFImage:model.medal_url placehoderImage:@" "];

    
}



@end
