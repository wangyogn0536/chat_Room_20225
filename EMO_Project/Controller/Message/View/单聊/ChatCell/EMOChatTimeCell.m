//
//  EMOChatTimeCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOChatTimeCell.h"

@implementation EMOChatTimeCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {

        _timeLab = [UILabel labelWithText:@"8月2日16 : 20" font:PFSCMedium(10) textColor:@"#929292" textAlignment:NSTextAlignmentCenter];
        [self addSubview:_timeLab];
        
        [_timeLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.mas_equalTo(0);
            make.top.mas_equalTo(5);
            make.height.mas_equalTo(15);
        }];
        
    }
    return self;
}

- (void)cellDataObj:(EMOChatModel *)model{
    
    self.timeLab.text = model.time;
    
}

@end
