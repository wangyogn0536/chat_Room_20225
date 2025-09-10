//
//  EMOAutoresizeLabelFlowCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import "EMOAutoresizeLabelFlowCell.h"

#import "EMOAutoresizeLabelFlowConfig.h"

@implementation EMOAutoresizeLabelFlowCell

- (UILabel *)titleLabel {
    if (_titleLabel == nil) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.backgroundColor = [EMOAutoresizeLabelFlowConfig shareConfig].itemColor;
        _titleLabel.textColor = [EMOAutoresizeLabelFlowConfig shareConfig].textColor;
        _titleLabel.font = [EMOAutoresizeLabelFlowConfig shareConfig].textFont;
        _titleLabel.layer.cornerRadius = [EMOAutoresizeLabelFlowConfig shareConfig].itemCornerRaius;
        _titleLabel.layer.masksToBounds = YES;
        _titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _titleLabel;
}

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self.contentView addSubview:self.titleLabel];
    }
    return self;
}

- (void)configCellWithTitle:(NSString *)title {
    self.titleLabel.frame = self.bounds;
    self.titleLabel.text = title;
}


@end
