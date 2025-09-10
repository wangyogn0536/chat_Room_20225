//
//  EMOReportPhotoCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/9.
//

#import "EMOReportPhotoCell.h"

@implementation EMOReportPhotoCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}


- (IBAction)deleteAction:(UIButton *)sender {
    
    if (self.deleteButtonAction) {
        self.deleteButtonAction(self);
    }
    
}

@end
