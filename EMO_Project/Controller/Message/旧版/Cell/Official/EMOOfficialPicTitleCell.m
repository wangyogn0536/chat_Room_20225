//
//  EMOOfficialPicTitleCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOOfficialPicTitleCell.h"

@implementation EMOOfficialPicTitleCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.backgroundColor = FCOLOR(@"#F7F7F7");
}

- (void)cellDataObj:(EMOSystemModel *)model{
    
    _timeLab.text = model.created_at;
    _detailLab.text = model.content;
    [_imgView emo_AFImage:model.img placehoderImage:@" "];
    
}

@end
