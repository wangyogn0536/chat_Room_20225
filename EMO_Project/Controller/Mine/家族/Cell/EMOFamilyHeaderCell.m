//
//  EMOFamilyHeaderCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/22.
//

#import "EMOFamilyHeaderCell.h"

@interface EMOFamilyHeaderCell ()

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *idLab;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;
@property (weak, nonatomic) IBOutlet UIImageView *numImg;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UILabel *peopleLab;

@end

@implementation EMOFamilyHeaderCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.backgroundColor = UIColor.clearColor;

}

- (void)cellDataObj:(EMOFamilyModel *)model{
    
    [_imgView emo_AFImage:model.img_url placehoderImage:DEFAULT_USERHEAD];
    if (model.sort < 4) {
        _numImg.hidden = 0;
        _numImg.image = IMAGE(FORMAT(@"EMO_mine_%zd",40+model.sort));
    }else{
        _numImg.hidden = 1;
    }
    
    _idLab.text = FORMAT(@"ID:%zd",model.familyId);
    _numLab.text = IntToString(model.sort);
    _nameLab.text = model.name;
    _valueLab.text = model.heat > 10000? FORMAT(@"火爆值：%.1fW",model.heat/10000.0) : FORMAT(@"火爆值：%zd",model.heat);
    _peopleLab.text = IntToString(self.number);
}
@end
