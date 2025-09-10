//
//  EMOUserSettingTableCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOUserSettingTableCell.h"

@interface EMOUserSettingTableCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *outBtn;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UIImageView *nextImg;


@end

@implementation EMOUserSettingTableCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)setTitleStr:(NSString *)titleStr{
    
    self.titleLab.hidden = NO;
    self.nextImg.hidden = NO;
    self.detailLab.hidden = YES;
    self.outBtn.hidden = YES;
    
    self.titleLab.text = titleStr;
    
    if ([titleStr isEqualToString:@"注销账户"]) {
        self.detailLab.hidden = NO;
        
    }else if ([titleStr isEqualToString:@"退出账号"]){
        
        self.titleLab.hidden = YES;
        self.nextImg.hidden = YES;
        self.outBtn.hidden = NO;
        self.outBtn.text = titleStr;
    }
    
    
    
}

@end
