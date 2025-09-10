//
//  EMOUserEditPhotoCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/24.
//

#import "EMOUserEditPhotoCell.h"

@interface EMOUserEditPhotoCell ()


@end

@implementation EMOUserEditPhotoCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}


- (IBAction)deleteAction:(UIButton *)sender {
    
    if (self.deleteCallBack) {
        self.deleteCallBack(self);
    }
    
}

@end
