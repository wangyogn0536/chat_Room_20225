//
//  EMOAddressBookCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOAddressBookCell.h"

@interface EMOAddressBookCell ()

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfoModel   * model;

@end

@implementation EMOAddressBookCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    [_focuBtn setImage:IMAGE(@"EMO_friend_21") forState:UIControlStateNormal];
    [_focuBtn setImage:IMAGE(@"EMO_friend_30") forState:UIControlStateSelected];
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}


- (IBAction)buttonAction:(UIButton *)sender {
    WS(weakSelf);
    [EMONetWork emo_post:api_follower_operate param:@{@"user_id":@(self.model.user_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {

            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
                [weakSelf.delegate _tableviewSelect:weakSelf index:0];
            }

            HUD(@"操作成功");
        }
    }];

}

- (void)cellDataObj:(EMOUserInfoModel *)model{
    
    _model = model;
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = model.nickname;
    _detailLab.text = model.autograph;
    
    _addressView.hidden = NO;
    _addressLab.text = model.city;
    if (!model.city) {
        _addressView.hidden = YES;
    }
    
    _focuBtn.hidden = NO;

//    if (self.type == 3) {
//        _focuBtn.hidden = YES;
//    }
    
    _focuBtn.selected = model.is_follow;
    
}

@end
