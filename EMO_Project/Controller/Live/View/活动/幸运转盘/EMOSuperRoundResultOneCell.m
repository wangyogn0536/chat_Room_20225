//
//  EMOSuperRoundResultOneCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOSuperRoundResultOneCell.h"

@interface EMOSuperRoundResultOneCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UIView *numView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;

@end

@implementation EMOSuperRoundResultOneCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setModel:(EMOLotteryModel *)model{
    
    [_giftView emo_AFImage:model.icon placehoderImage:@" "];
    
    _numLab.text = FORMAT(@"x%zd",model.number);
    if (model.reward_type==2) {
        _titleLab.text = FORMAT(@"%@(%zd天)",model.name,model.day);
    }else{
        _titleLab.text = model.name;
    }
    _priceLab.text = FORMAT(@"%zd金币",model.price);
    
}

@end
