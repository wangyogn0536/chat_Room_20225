//
//  EMORoundPanPoolCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/29.
//

#import "EMORoundPanPoolCell.h"

@interface EMORoundPanPoolCell ()

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;


@end

@implementation EMORoundPanPoolCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setModel:(EMOLotteryModel *)model{

    _imgView.image = IMAGE(@"EMO_niudan_18");
    [_giftView emo_AFImage:model.icon placehoderImage:@" "];
    
    if (model.reward_type==2) {
        _titleLab.text = FORMAT(@"%@(%zd天)",model.name,model.day);
    }else{
        _titleLab.text = model.name;
    }
    _priceLab.text = FORMAT(@"%zd金币",model.price);

}

@end
