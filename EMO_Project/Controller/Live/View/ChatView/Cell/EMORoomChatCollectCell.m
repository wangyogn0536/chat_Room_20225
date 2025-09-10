//
//  EMORoomChatCollectCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMORoomChatCollectCell.h"

@interface EMORoomChatCollectCell ()

@property (weak, nonatomic) IBOutlet UIButton *collectBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomChatModel   * model;

@end

@implementation EMORoomChatCollectCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)cellDataObj:(EMORoomChatModel *)model{
    
    _model = model;
    
    _collectBtn.selected = model.is_collect;
    
}


- (IBAction)collectAction:(UIButton *)sender {
    
    if (!_model.is_collect) {
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomCollectRoom, @{});
    }
}

@end
