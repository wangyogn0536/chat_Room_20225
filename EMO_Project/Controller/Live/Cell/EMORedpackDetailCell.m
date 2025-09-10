//
//  EMORedpackDetailCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMORedpackDetailCell.h"

@interface EMORedpackDetailCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *numLab;

@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;

@end

@implementation EMORedpackDetailCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)cellDataObj:(EMORedpakeListModel *)model{
    
    _titleLab.text = model.desc;
    _numLab.text = self.isSend? FORMAT(@"-%zd%@",model.num,model.type==1?@"金币":@"积分") : FORMAT(@"+%zd%@",model.num,model.type==1?@"金币":@"积分");
    _numLab.textColor = self.isSend? FCOLOR(@"#141414") : FCOLOR(@"#8886FF");
    _detailLab.text = self.isSend? @"发出日期" : @"领取日期";
    _timeLab.text = model.created_at;
    
    if (!_isSend) {
        _imgView.hidden = YES;
        _cons_w.constant = 0;
    }
}

- (void)setModel:(EMORedpakeModel *)model{
    
    _titleLab.text = model.nickname;
    _numLab.text = FORMAT(@"+%zd%@",model.num,self.type==1?@"金币":@"积分");
    _detailLab.text = self.isSend? @"发出日期" : @"领取日期";
    _timeLab.text = model.time;
    
}

@end
