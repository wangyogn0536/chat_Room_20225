//
//  EMOMineGiftListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOMineGiftListCell.h"

@interface EMOMineGiftListCell ()

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *numLab;


@end

@implementation EMOMineGiftListCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setModel:(EMOUserGiftModel *)model{
    
    WeakSelf
    [_imgView emo_AFImage:model.static_url placehoderImage:EMO_Defult_Place completed:^(UIImage * _Nonnull image, NSURL * _Nonnull url, BOOL isResult) {
       
        if (model.is_received) {
            weakSelf.imgView.image = image;
        }else{
            weakSelf.imgView.image = [image grayImage:image];
        }
        
    }];
    _nameLab.text = model.name;
    _numLab.text = FORMAT(@"x%zd",model.number);
}


@end
