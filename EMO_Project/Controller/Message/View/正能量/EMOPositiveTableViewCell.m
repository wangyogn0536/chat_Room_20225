//
//  EMOPositiveTableViewCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOPositiveTableViewCell.h"

@interface EMOPositiveTableViewCell ()

@property(nonatomic,strong)UIImageView * iconImgView;

@end

@implementation EMOPositiveTableViewCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = KClearColor;
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.iconImgView];
    self.iconImgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(5, 15, 5, 15));
    
    self.iconImgView.cornerRadius=10;

}
- (void)setBannerModel:(EMOBannerModel *)bannerModel
{
    [self.iconImgView emo_AFImage:bannerModel.cover_url placehoderImage:@" "];
}

#pragma mark lazy


- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
        _iconImgView.userInteractionEnabled=YES;
    }
    return _iconImgView;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}


@end
