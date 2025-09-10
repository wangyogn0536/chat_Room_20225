//
//  EMORotayHistoryCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/23.
//

#import "EMORotayHistoryCell.h"

@interface EMORotayHistoryCell ()

@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *numLab;


@end

@implementation EMORotayHistoryCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)cellDataObj:(EMOLotteryModel *)model{
    
    _timeLab.text = model.created_at;
    _titleLab.text = model.reward_name;
    _numLab.text = FORMAT(@"x%zd",model.number);
}
@end
