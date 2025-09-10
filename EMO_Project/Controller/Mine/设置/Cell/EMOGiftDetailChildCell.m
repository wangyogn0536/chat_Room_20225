//
//  EMOGiftDetailChildCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/29.
//

#import "EMOGiftDetailChildCell.h"

@interface EMOGiftDetailChildCell ()

@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *peiceLab;
@property (weak, nonatomic) IBOutlet UILabel *typeLab;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UIImageView *avatarView;

@end

@implementation EMOGiftDetailChildCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)cellDataObj:(EMOGiftModel *)model{
    
    _nameLab.text = model.nickname;
    _peiceLab.text = FORMAT(@"%zd金币",model.price);
    if (_isSendGift) {
        _typeLab.text = FORMAT(@"送Ta【%@x%zd】",model.name,model.number);
    }else{
        _typeLab.text = FORMAT(@"送我【%@x%zd】",model.name,model.number);
    }
    
    _timeLab.text = model.created_at;
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
}


@end
