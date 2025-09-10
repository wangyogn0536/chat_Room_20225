//
//  EMOMineVisitorsCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOMineVisitorsCell.h"

@interface EMOMineVisitorsCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;
@property (weak, nonatomic) IBOutlet UILabel *ageLab;
@property (weak, nonatomic) IBOutlet UIView *ageView;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfoModel   * infoModel;

@end

@implementation EMOMineVisitorsCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}


- (IBAction)buttonAction:(id)sender {
    
    EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
    singleChatVC.user_id = [EMOAPPTool chatUserID:self.infoModel.user_id];

    singleChatVC.hidesBottomBarWhenPushed = YES;
    [[EMOCommenMethods currentVC].navigationController pushViewController:singleChatVC animated:YES];
}


- (void)cellDataObj:(EMOUserInfoModel *)model{
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = model.nickname;
    _timeLab.text = model.created_at;
    _detailLab.text = model.type;
    
    
    _ageImg.image = [EMOAPPTool ageImg:model.sex];
    _ageView.backgroundColor = [EMOAPPTool ageViewColor:model.sex];
    _ageLab.text = IntToString(model.age);
    
    _infoModel = model;
}


@end
