//
//  EMORoomGiftChatCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/29.
//

#import "EMORoomGiftChatCell.h"

#import "EMOUserLevelView.h"

@interface EMORoomGiftChatCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatatView;
@property (weak, nonatomic) IBOutlet UIImageView *avatarBoxView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UIImageView *sexView;

@property (weak, nonatomic) IBOutlet UILabel *toNameLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UIImageView *backImgView;
@property (weak, nonatomic) IBOutlet UIView *charmView;
@property (weak, nonatomic) IBOutlet UIImageView *nobleView;
@property (weak, nonatomic) IBOutlet UILabel *mangHeLab;

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * bubblesView;
@property (nonatomic, strong) EMOUserLevelView   * leverView;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomChatModel   * model;

@end

@implementation EMORoomGiftChatCell
- (EMOUserLevelView *)leverView
{
    if (!_leverView) {
        _leverView=[EMOUserLevelView new];
    }
    return _leverView;
}
- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    [self.charmView addSubview:self.leverView];
    [self.leverView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.right.left.bottom.mas_equalTo(0);
    }];
    UIEdgeInsets edgeInsets = UIEdgeInsetsMake(15, 15, 15, 15);
    UIImageResizingMode mode = UIImageResizingModeStretch;
    UIImage *newImage = [IMAGE(@"EMO_room_img_51") resizableImageWithCapInsets:edgeInsets resizingMode:mode];
    _bubblesView = [[UIImageView alloc]initWithImage:newImage];
    [self.contentView addSubview:_bubblesView];
    
    [_bubblesView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(_backImgView);
    }];
    
    _avatatView.userInteractionEnabled = YES;
    _avatarBoxView.userInteractionEnabled = YES;
    
    [_avatarBoxView addTarget:self action:@selector(avatarAction)];
    UILongPressGestureRecognizer *longPgr = [[UILongPressGestureRecognizer alloc]initWithTarget:self action:@selector(longPressGestureAction:)];
    longPgr.minimumPressDuration = 1;
    [_avatarBoxView addGestureRecognizer:longPgr];
    
}

- (void)cellDataObj:(EMORoomChatModel *)model{
    
    _model = model;
    
    [_avatatView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];
    [_avatarBoxView emo_AFImage:model.fromUserInfo.dress_info.seat_url placehoderImage:@" "];

    _nameLab.text = model.fromUserInfo.nickname;
    _sexView.image = model.fromUserInfo.sex==1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");
        
    _detailLab.text = FORMAT(@"%@(%zd金币)",model.giftInfo.name,model.giftInfo.price);
    UIEdgeInsets edgeInsets = UIEdgeInsetsMake(15, 15, 15, 15);
    UIImageResizingMode mode = UIImageResizingModeStretch;
    UIImage *newImage;

    if (model.giftInfo.price>=3344)
    {
        newImage = [IMAGE(@"myhong") resizableImageWithCapInsets:edgeInsets resizingMode:mode];
    }else if (model.giftInfo.price>=520)
    {
        newImage = [IMAGE(@"myhuang") resizableImageWithCapInsets:edgeInsets resizingMode:mode];
    }else
    {
        newImage = [IMAGE(@"mylan") resizableImageWithCapInsets:edgeInsets resizingMode:mode];
    }
    [_bubblesView setImage:newImage];


    _numLab.text = FORMAT(@"x%zd",model.giftInfo.num);
    
    [_giftView emo_AFImage:model.giftInfo.static_url placehoderImage:@" "];
    
    self.leverView.levelUrl=model.fromUserInfo.level_info.icon_url;
    self.leverView.levelNum=model.fromUserInfo.level_info.level;
    [_nobleView emo_AFImage:model.fromUserInfo.nobel_info.icon_url placehoderImage:@" "];

    NSInteger count = 0;
    if (model.giftInfo.is_manghe) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.mangHeLab.hidden = NO;
        });

        count = 4;
    }else{
        dispatch_async(dispatch_get_main_queue(), ^{
            self.mangHeLab.hidden = YES;
        });
        count = 6;
    }
    
    if (model.toUserInfo.nickname.length > count) {
        NSString *nameStr = [model.toUserInfo.nickname substringToIndex:count];
        _toNameLab.text = FORMAT(@"%@...",nameStr);
        
    }else{
        _toNameLab.text = model.toUserInfo.nickname;
    }

}

- (void)avatarAction{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomLookUserDetail, @{@"userId":@(self.model.fromUserInfo.user_id)});
}

- (void)longPressGestureAction:(UILongPressGestureRecognizer *)longPressRecognizer{
    
    if (longPressRecognizer.state != UIGestureRecognizerStateBegan) return;
    
    if (self.model.fromUserInfo.user_id == USER.info.user_id) {
        HUD(@"爱生活，爱自己");
        return;
    }
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomAtUserAction, @{@"name":self.model.fromUserInfo.nickname});
    
}

@end
