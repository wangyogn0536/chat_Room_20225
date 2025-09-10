//
//  EMOSuperRoundPoolCell.m
//  iOS_Project
//
//  Created by 张维 on 2021/11/29.
//

#import "EMOSuperRoundPoolCell.h"

@interface EMOSuperRoundPoolCell ()

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;


@end

@implementation EMOSuperRoundPoolCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}
- (void)setModel:(EMOLotteryModel *)model{

    _imgView.image = IMAGE(@"EMO_niudan_18");
    [_giftView EMO_AFImage:model.icon placehoderImage:@" "];
    
    if (model.reward_type==2) {
        _titleLab.text = FORMAT(@"%@(%zd天)",model.name,model.day);
    }else{
        _titleLab.text = model.name;
    }
    _priceLab.text = FORMAT(@"%zd金币",model.price);

}

@end
