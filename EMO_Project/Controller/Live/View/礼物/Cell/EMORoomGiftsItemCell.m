//
//  EMORoomGiftsItemCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/29.
//

#import "EMORoomGiftsItemCell.h"

@interface EMORoomGiftsItemCell ()

@property (weak, nonatomic) IBOutlet UIView *numView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;

@end

@implementation EMORoomGiftsItemCell


- (void)setModel:(EMOGiftModel *)model{
    
    [_giftView emo_AFImage:model.static_url placehoderImage:EMO_Defult_Place];
    _nameLab.text = model.name;
    _priceLab.text = FORMAT(@"%zd币",model.price);
    
    if (model.id == 0) {
        _giftView.hidden = YES;
        _nameLab.hidden = YES;
        _priceLab.hidden = YES;
    }else{
        _giftView.hidden = NO;
        _nameLab.hidden = NO;
        _priceLab.hidden = NO;
    }
    
    _numLab.text = FORMAT(@"x%zd",model.number);

    _numView.hidden = YES;
    if (self.giftType == EMORoomGiftBox && model.id > 0) {
        _numView.hidden = NO;
    }
}

@end
