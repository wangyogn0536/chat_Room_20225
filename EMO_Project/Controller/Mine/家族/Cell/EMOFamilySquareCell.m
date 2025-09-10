//
//  EMOFamilySquareCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/13.
//

#import "EMOFamilySquareCell.h"

@interface EMOFamilySquareCell ()

@property (weak, nonatomic) IBOutlet UIImageView *numImg;
@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UILabel *peopleLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;


@end

@implementation EMOFamilySquareCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)cellDataObj:(EMOFamilyModel *)model{
    
    [_imgView emo_AFImage:model.img_url placehoderImage:DEFAULT_USERHEAD];
    
    if (self.indexPath.row < 3) {
        _numImg.hidden = 0;
        _numImg.image = IMAGE(FORMAT(@"EMO_mine_%zd",41+self.indexPath.row));
        _valueLab.textColor = FCOLOR(@"#FF5E5E");
    }else{
        _numImg.hidden = 1;
        _valueLab.textColor = FCOLOR(@"#333333");
    }
    
    _numLab.text = IntToString(self.indexPath.row+1);
    _nameLab.text = model.name;
    _peopleLab.text = FORMAT(@"%@人",IntToString(model.number));
    _detailLab.text = FORMAT(@"族长：%@",model.nickname);
    _valueLab.text = model.heat > 10000? FORMAT(@"%.1fW\n火爆值",model.heat/10000.0) : FORMAT(@"%zd\n火爆值",model.heat);
    
}

@end
