//
//  NewHomeCollectionViewCell.m
//  EMO_Project
//
//  Created by 有事明天说 on 2025/8/28.
//

#import "NewHomeCollectionViewCell.h"
@interface NewHomeCollectionViewCell ()
@property (weak, nonatomic) IBOutlet UIImageView *roomBg;
@property (weak, nonatomic) IBOutlet UIImageView *tagimg;
@property (weak, nonatomic) IBOutlet UILabel *nickName;
@property (weak, nonatomic) IBOutlet UIImageView *userHeader;
@property (weak, nonatomic) IBOutlet UIButton *hot;
@property (weak, nonatomic) IBOutlet UILabel *roomName;

@end
@implementation NewHomeCollectionViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}
- (void)setModel:(EMOHomeRoomModel *)model{
    
    _model = model;
 
    [self.roomBg sd_setImageWithURL:[NSURL URLWithString:model.cover_url]placeholderImage:[UIImage imageNamed:@"homecall1"]];
    
    [self.tagimg sd_setImageWithURL:[NSURL URLWithString:model.label_url ] placeholderImage:[UIImage imageNamed:@"home_9"]];
    
    self.nickName.text = model.nickname;
    
    [self.userHeader sd_setImageWithURL:[NSURL URLWithString:model.avatar ] placeholderImage:[UIImage imageNamed:@"homecall1"]];
    
    self.roomName.text = model.room_name;
    
    if (model.heat > 10000) {
//        int a  = model.heat / 10000;
        int a = (int)(model.heat / 10000);
        [self.hot setTitle:[NSString stringWithFormat:@" %dW",a] forState:UIControlStateNormal];
    }else{
        [self.hot setTitle:[NSString stringWithFormat:@" %ld",model.heat] forState:UIControlStateNormal];

    }
}
@end
