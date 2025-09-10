//
//  EMOFamilyRoomListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/4/6.
//

#import "EMOFamilyRoomListCell.h"

@interface EMOFamilyRoomListCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *idLabel;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMOFamilyRoomListCell

- (void)awakeFromNib {
    [super awakeFromNib];
    [self.contentView addSubview:self.numBtn];
}


- (void)cellDataObj:(EMOHomeRoomModel *)model{
    [_avatarView emo_AFImage:model.cover_url placehoderImage:@" "];
    _nameLab.text = model.name;

    _idLabel.text = IntToString(model.roomid);
    [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.contentView, 20)
    .centerYEqualToView(self.contentView)
    .heightIs(20)
    .widthIs(35+numW);

}
- (UIButton *)numBtn
{
    if (!_numBtn)
    {
        _numBtn=[UIButton buttonWithTitle:@"0" titleColor:@"#F1BBFF" font:PFSCRegular(12)];
        [_numBtn setImage:IMAGE(@"myfire") forState:UIControlStateNormal];
        
        [_numBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:2];
    }
    return _numBtn;
}

@end
