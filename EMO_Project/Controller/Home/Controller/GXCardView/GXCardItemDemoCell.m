//
//  GXCardItemDemoCell.m
//  GXCardViewDemo
//
//  Created by Gin on 2018/8/3.
//  Copyright © 2018年 gin. All rights reserved.
//

#import "GXCardItemDemoCell.h"
#import "EMOUserLabelItemCell.h"
#import "UICollectionViewLeftAlignedLayout.h"

@interface GXCardItemDemoCell ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UIView *soundView;
@property (weak, nonatomic) IBOutlet UIImageView *soundImg;

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isPlay;

@end

@implementation GXCardItemDemoCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    self.yy_radius = 21.0;
    self.layer.borderColor = [UIColor grayColor].CGColor;

        
    [self addTarget:self action:@selector(selectAction)];
}
- (IBAction)playSoundAction:(UIButton *)sender {

    if (self.model.voice_time == 0) {
        return;
    }
    
    if (self.isPlay) {
        [self.soundImg EMO_stopAnimation];
        [EMORecordPlayManager instance].currentPlayUrl = @"";
        [[EMORecordPlayManager instance] stop];
        
        return;
    }
    
    MJWeakSelf
    [EMORecordPlayManager instance].currentPlayUrl = self.model.voice_sign;
    [EMORecordPlayManager instance].imgView = self.soundImg;

    NSMutableArray *animArr = @[].mutableCopy;
    [animArr addObject:IMAGE(@"EMO_friend_51") ];
    [animArr addObject:IMAGE(@"EMO_friend_52") ];
    [animArr addObject:IMAGE(@"EMO_friend_53") ];
    
    [[EMORecordPlayManager instance] playWithUrlStr:self.model.voice_sign success:^(BOOL success) {
        [weakSelf.soundImg EMO_startAnimation:1.5 images:animArr count:0];
        weakSelf.isPlay = YES;
    } complete:^(NSError * _Nonnull error) {
        [weakSelf.soundImg EMO_stopAnimation];
        [EMORecordPlayManager instance].currentPlayUrl = @"";
        weakSelf.isPlay = NO;
    }];
}

- (void)selectAction{
    
//    FISHCPUserDetailVC *vc = FISHCPUserDetailVC.new;
//    vc.user_id = self.model.user_id;
//    vc.hidesBottomBarWhenPushed = YES;
//    [FISHCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    
}

- (void)setModel:(EMOUserInfoModel *)model{
    _model = model;
    
    if (model.img_list.count > 0) {
        [_imgView emo_AFImage:model.img_list[0] placehoderImage:@" "];
    }else{
        [_imgView emo_AFImage:model.avatar placehoderImage:@" "];
    }
    
    _nameLab.text = model.nickname;
    _ageImg.image = model.sex==1? IMAGE(@"mycpboy"):IMAGE(@"mycpgirl");
    
    _detailLab.text = model.autograph;
    
    _soundView.hidden = !model.voice_time;
    
    _timeLab.text = FORMAT(@"%d''",model.voice_time);
        
}

- (void)dealloc{
    [self.soundImg EMO_stopAnimation];
    [EMORecordPlayManager instance].currentPlayUrl = @"";
    [[EMORecordPlayManager instance] stop];
}

@end
