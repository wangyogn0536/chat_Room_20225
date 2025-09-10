//
//  EMORoundPanResultCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMORoundPanResultCell.h"

@interface EMORoundPanResultCell ()

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UIView *numView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;

@end

@implementation EMORoundPanResultCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}


- (void)setModel:(EMOLotteryModel *)model{
    

    _imgView.image = IMAGE(@"EMO_niudan_18");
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
