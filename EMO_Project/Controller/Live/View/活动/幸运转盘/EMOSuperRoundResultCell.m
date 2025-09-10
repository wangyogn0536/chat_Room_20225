//
//  EMOSuperRoundResultCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/24.
//

#import "EMOSuperRoundResultCell.h"
@interface EMOSuperRoundResultCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UIView *numView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UIImageView *giftView;
@property (weak, nonatomic) IBOutlet UIImageView *boximg;

@end

@implementation EMOSuperRoundResultCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setModel:(EMOLotteryModel *)model{
//    EMOAPPTool.shared.gameStr = @"plp";

    if ([EMOAPPTool.shared.gameStr isEqualToString:@"plp"]){
        
        self.boximg.image = [UIImage imageNamed:@"mygiftitemcellbk1"];
    }else if ([EMOAPPTool.shared.gameStr isEqualToString:@"wzdg"]){
        self.boximg.image = [UIImage imageNamed:@"mygiftitemcellbk"];
    }else if ([EMOAPPTool.shared.gameStr isEqualToString:@"shsj"]){
        self.boximg.image = [UIImage imageNamed:@"mygiftitemcellbk2"];

    }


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
