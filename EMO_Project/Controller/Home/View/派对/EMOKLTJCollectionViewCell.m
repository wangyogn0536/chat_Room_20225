//
//  EMOKLTJCollectionViewCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMOKLTJCollectionViewCell.h"

@interface EMOKLTJCollectionViewCell ()

@property(nonatomic,strong)UIImageView * iconImgView;


@end

@implementation EMOKLTJCollectionViewCell
- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.iconImgView];

    self.iconImgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);
}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    if ([dataModel isMemberOfClass:[EMOGameModel class]])
    {
        EMOGameModel * model =(EMOGameModel *)dataModel;
        
        [self.iconImgView emo_AFImage:model.icon_url placehoderImage:@" "];
    }
}

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        [_iconImgView setImage:IMAGE(@"bk")];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}

@end
