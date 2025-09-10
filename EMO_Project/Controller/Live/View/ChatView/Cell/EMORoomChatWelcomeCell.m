//
//  EMORoomChatWelcomeCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMORoomChatWelcomeCell.h"

@interface EMORoomChatWelcomeCell ()

@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UIButton *welcomeBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomChatModel   * model;

@end

@implementation EMORoomChatWelcomeCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}


- (IBAction)buttonWelcomeAction:(UIButton *)sender {
    
    _model.fromUserInfo.isWelcome = YES;
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomWelcome, @{@"model":_model});
    
}

- (void)cellDataObj:(EMORoomChatModel *)model{
    
    _model = model;
    
    _nameLab.text = model.fromUserInfo.nickname;
    _welcomeBtn.hidden = model.fromUserInfo.isWelcome;
    
    if (model.fromUserInfo.user_id == USER.info.user_id) {
        dispatch_async(dispatch_get_main_queue(), ^{
            _welcomeBtn.hidden = YES;
        });
    }
    
}


- (IBAction)nameActionClick:(UIButton *)sender {
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomLookUserDetail, @{@"userId":@(self.model.fromUserInfo.user_id)});
    
}

@end
