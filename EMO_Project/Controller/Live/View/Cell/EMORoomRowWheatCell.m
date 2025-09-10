//
//  EMORoomRowWheatCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMORoomRowWheatCell.h"

@interface EMORoomRowWheatCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *idLab;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UIButton *buttonBtn;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *widthCon;

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfo   * info;
@end

@implementation EMORoomRowWheatCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.backgroundColor = FCOLOR(@"#F8F9FC");
}


- (void)cellDataObj:(EMOUserInfo *)model{
    
    _info = model;
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = model.nickname;
    _idLab.text = model.number? FORMAT(@"ID:%zd",model.number) : FORMAT(@"ID:%zd",model.user_id);
    
    _timeLab.text = model.created_at;
    
    if (_manager == 0) {
        
        _buttonBtn.hidden = YES;
        _widthCon.constant = 0;
        
    }else
    {
        _buttonBtn.hidden = NO;
        _widthCon.constant = 75;

    }
    
    
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomApplyWheat, (@{@"wheat":@(_wheat),@"user_id":@(_info.user_id)}));
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
        [self.delegate _tableviewSelect:self index:0];
    }
}


@end
