//
//  EMOOfficialTitleCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOOfficialTitleCell.h"

@implementation EMOOfficialTitleCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.backgroundColor = FCOLOR(@"#F7F7F7");
}

- (void)cellDataObj:(EMOSystemModel *)model{
    
    _timeLab.text = model.created_at;
    _titleLab.text = model.title;
    _detailLab.text = model.content;
    
}
@end
