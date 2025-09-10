//
//  EMORoomBannedCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMORoomBannedCell.h"

@interface EMORoomBannedCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarViw;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;
/** <#statements#>  */
@property (nonatomic, strong) EMOBannedModel   * model;

@end

@implementation EMORoomBannedCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}



- (IBAction)buttonAction:(UIButton *)sender {
    
    NSDictionary *dict = @{
        
        @"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),
        @"id":@(self.model.bannedId)
    };
    WS(weakSelf);
    [EMONetWork emo_post:api_room_remove_kickout param:dict succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            
            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
                [weakSelf.delegate _tableviewSelect:weakSelf index:0];
            }            
        }
        
    }];
    
}


- (void)cellDataObj:(EMOBannedModel *)model{
    
    _model = model;
    
    [_avatarViw emo_AFImage:model.out_avatar placehoderImage:DEFAULT_USERHEAD];
    _titleLab.text = FORMAT(@"%@ ID:%zd",model.out_nickname,model.out_user_id);
    _timeLab.text = FORMAT(@"%@解封",model.expire_time);
    
}

@end
