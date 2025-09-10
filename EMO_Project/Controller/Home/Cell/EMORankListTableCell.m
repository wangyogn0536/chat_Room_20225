//
//  EMORankListTableCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMORankListTableCell.h"

#import "EMOUserLevelView.h"

@interface EMORankListTableCell ()

@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UIImageView *numImg;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;

@property (weak, nonatomic) IBOutlet UIImageView *charmImg;

@property (weak, nonatomic) IBOutlet UIImageView *nobelImg;

@property (strong, nonatomic) EMOUserLevelView *levelView;

@end

@implementation EMORankListTableCell

- (EMOUserLevelView *)levelView
{
    if (!_levelView)
    {
        _levelView=[EMOUserLevelView new];
    }
    return _levelView;
}
- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    [self.charmImg addSubview:self.levelView];
    [self.levelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];
}

- (void)cellDataObj:(EMORoomRankModel *)model{
    
    if (self.indexPath.row < 3) {
        _numImg.hidden = NO;
        _numImg.image = IMAGE(FORMAT(@"EMO_home_%zd",14+self.indexPath.row));
    }else{
        _numImg.hidden = YES;
        _numLab.text = IntToString(self.indexPath.row+1);
    }
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    
    _ageImg.image = model.sex == 1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");
    _nameLab.text = model.nickname;
    _valueLab.text =  FORMAT(@"%zd",model.total_num);
    self.levelView.levelUrl=model.level_info.icon_url;
    self.levelView.levelNum=model.level_info.level;
    [self.nobelImg emo_AFImage:model.nobel_info.icon_url placehoderImage:@" "];

    
    if (_index == 0) {
        _titleLab.text = @"财富值";
        _charmImg.hidden = NO;
            
    }else{
        _titleLab.text = @"魅力值";
//        _charmImg.hidden = YES;
    }
    
}

@end
