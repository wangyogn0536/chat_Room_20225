//
//  EMOMemberValueCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMOMemberValueCell.h"

@interface EMOMemberValueCell ()

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *levelLab;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;


@end

@implementation EMOMemberValueCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    self.backgroundColor = FCOLOR(@"#FAFAFA");

}

- (void)cellDataObj:(EMOUserLevelModel *)model{
    
    [_imgView emo_AFImage:model.icon_url placehoderImage:@" "];
    
    _levelLab.text = FORMAT(@"%@",model.name);
//    if (!CheckArrayNull(model.level_num_exp)) {
//        NSString * fistLevel =model.level_num_exp.firstObject;
//        NSString * lastLevel =model.level_num_exp.lastObject;
//
//        NSArray * firstArr =[fistLevel componentsSeparatedByString:@":"];
//        NSArray * lastArr =[lastLevel componentsSeparatedByString:@":"];
//
//        NSString * level1 =firstArr.firstObject;
//        NSString * level2 =lastArr.firstObject;
//
//        _levelLab.text = FORMAT(@"%@-%@",level1,level2);
////
//    }
    _valueLab.text = KIFISNULL(model.exp);
    
}

@end
