//
//  EMORoomChatMakeWishCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMORoomChatMakeWishCell.h"

@interface EMORoomChatMakeWishCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;
@property (weak, nonatomic) IBOutlet UIImageView *giftBgView;

@property (nonatomic, strong) EMORoomChatModel   * chatModel;

@end

@implementation EMORoomChatMakeWishCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    _giftBgView.userInteractionEnabled=YES;
    UITapGestureRecognizer *tapPgr = [[UITapGestureRecognizer alloc]initWithTarget:self action:@selector(tapPressGestureAction:)];
    [_giftBgView addGestureRecognizer:tapPgr];

}
- (void)tapPressGestureAction:(UITapGestureRecognizer *)longPressRecognizer{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomLookUserDetail, @{@"userId":@(self.chatModel.fromUserInfo.user_id)});

}


- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)cellDataObj:(EMORoomChatModel *)model{
    
    self.chatModel = model;

    EMOLotteryModel *lModel = model.roomLotteryInfo;
    NSString *nickName = model.fromUserInfo.nickname.length > 4 ? FORMAT(@"%@...",[model.fromUserInfo.nickname substringToIndex:4]) : model.fromUserInfo.nickname;
    _titleLab.text = FORMAT(@"恭喜 %@ 抽奖获得",nickName);
    
    _detailLab.text = FORMAT(@"%@ (%zd金币)x%zd",lModel.name,lModel.price,lModel.number);
    
    if (lModel.price >= 3344)
    {
        [_giftBgView setImage:IMAGE(@"myhong")];
    }else if (lModel.price >= 520)
    {
        [_giftBgView setImage:IMAGE(@"myhuang")];
    }else
    {
        [_giftBgView setImage:IMAGE(@"mylan")];
    }
    
    [_giftView emo_AFImage:lModel.icon placehoderImage:@" "];
    
}

@end
