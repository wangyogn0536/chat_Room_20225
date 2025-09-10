//
//  EMOScanGiftViewCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOScanGiftViewCell.h"

@interface EMOScanGiftViewCell ()

@end

@implementation EMOScanGiftViewCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.titleLab.backgroundColor = FCOLOR(@"#ECECEC");
    self.titleLab.textColor = FCOLOR(@"#141414");
    
}

- (void)setModel:(EMOGiftModel *)model{
    
    _titleLab.text = FORMAT(@"%@(%zd金币)",model.name,model.price);
    
}

- (void)setDict:(NSDictionary *)dict{
    
    _titleLab.text = dict[@"name"];
    
}

@end
