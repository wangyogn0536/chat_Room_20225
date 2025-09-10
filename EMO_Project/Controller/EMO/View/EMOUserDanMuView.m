//
//  EMOUserDanMuView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/20.
//

#import "EMOUserDanMuView.h"

@interface EMOUserDanMuView ()

@property (nonatomic, strong) UIImageView   * userImgView;

@property (nonatomic, strong) UILabel   * dmLab;

@end
@implementation EMOUserDanMuView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        [self addSubview:self.userImgView];
        [self addSubview:self.dmLab];
        self.userImgView.sd_layout
        .leftSpaceToView(self, 5)
        .centerYEqualToView(self)
        .widthIs(18)
        .heightEqualToWidth();
        self.userImgView.cornerRadius=9;
        self.dmLab.sd_layout
        .leftSpaceToView(self.userImgView, 5)
        .centerYEqualToView(self)
        .rightSpaceToView(self, 5)
        .heightIs(20);
        
    }
    return self;
}
- (void)setUserModel:(EMOUserInfo *)userModel
{
    _userModel=userModel;
    [self.userImgView emo_AFImage:userModel.avatar placehoderImage:DEFAULT_USERHEAD];
    self.dmLab.text=FORMAT(@"%@查看了你的纸条",userModel.nickname);
}
- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView=[UIImageView new];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;

}
- (UILabel *)dmLab
{
    if (!_dmLab)
    {
        _dmLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _dmLab;
}

@end
