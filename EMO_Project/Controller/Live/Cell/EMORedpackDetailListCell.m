//
//  EMORedpackDetailListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/18.
//

#import "EMORedpackDetailListCell.h"

@interface EMORedpackDetailListCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *numLab;

@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;

@end


@implementation EMORedpackDetailListCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)cellDataObj:(EMORedpakeModel *)model{
    
    _titleLab.text = FORMAT(@"红包发出到「%@」直播间",model.room_name);
    _numLab.text = FORMAT(@"-%zd%@",model.send_num,model.type == 1?@"金币":@"积分");
    _detailLab.text = @"发出时间";
    _timeLab.text = model.created_at;
    
}

@end
