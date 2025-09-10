//
//  EMOEmperorChildCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOEmperorChildCell.h"

@interface EMOEmperorChildCell ()


@property (weak, nonatomic) IBOutlet UILabel *timeLa;
@property (weak, nonatomic) IBOutlet UILabel *nickla;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;


@end

@implementation EMOEmperorChildCell



- (void)cellDataObj:(EMOLuckankListModel *)model{
    
    _nickla.text = model.nickname;
    _timeLa.text = model.time;
    _numLab.text = FORMAT(@"x%zd",model.number);
    [_giftView emo_AFImage:model.static_url placehoderImage:@" "];
 
}

@end
