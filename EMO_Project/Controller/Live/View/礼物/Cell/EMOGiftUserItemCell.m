//
//  EMOGiftUserItemCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOGiftUserItemCell.h"

@interface EMOGiftUserItemCell ()


@property (weak, nonatomic) IBOutlet UIButton *typeBtn;
@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UIImageView *backGView;

@end

@implementation EMOGiftUserItemCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setUserInfo:(EMOUserInfo *)userInfo{
    
    [_avatarView emo_AFImage:userInfo.avatar placehoderImage:DEFAULT_USERHEAD];
    
    _backGView.hidden = !_isSelectUser;
    _typeBtn.selected = _isSelectUser;
    
    [_typeBtn setTitle:FORMAT(@"用户") forState:0];
    
}


@end
