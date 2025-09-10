//
//  EMOUserTJCollectionViewCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMOUserTJCollectionViewCell.h"

@interface EMOUserTJCollectionViewCell ()

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel * hotLab;

@property(nonatomic,strong)UIImageView * topImgView;

@property(nonatomic,strong)UILabel * userNameLab;


@end

@implementation EMOUserTJCollectionViewCell
- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{

    [self.contentView addSubview:self.userImgView];
    
    self.userImgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView, 0)
    .rightSpaceToView(self.contentView, 0)
    .bottomSpaceToView(self.contentView, 0);
    
    self.userImgView.cornerRadius=8;
    

    
    [self.userImgView addSubview:self.topImgView];
    self.topImgView.sd_resetLayout
    .leftSpaceToView(self.userImgView, 0)
    .bottomSpaceToView(self.userImgView, 0)
    .rightSpaceToView(self.userImgView, 0)
    .heightIs(20);
    
    [self.topImgView addSubview:self.userNameLab];

    self.userNameLab.sd_resetLayout
    .leftSpaceToView(self.topImgView, 5)
    .centerYEqualToView(self.topImgView)
    .rightSpaceToView(self.topImgView, 5)
    .heightIs(20);

    
//    [self.userImgView addSubview:self.iconImgView];
//
//    self.iconImgView.sd_resetLayout
//    .leftSpaceToView(self.userImgView, 8)
//    .topSpaceToView(self.userImgView, 5)
//    .widthIs(8)
//    .heightIs(10);
//
//    [self.userImgView addSubview:self.hotLab];
//
//    self.hotLab.sd_resetLayout
//    .leftSpaceToView(self.iconImgView, 5)
//    .rightSpaceToView(self.userImgView, 0)
//    .centerYEqualToView(self.iconImgView)
//    .heightIs(18);

}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;
    [self.userImgView emo_AFImage:model.cover_url placehoderImage:@""];
    self.userNameLab.text=KIFISNULL(model.room_name);

//    self.hotLab.text=FORMAT(@"%ld",(long)model.heat);
}

- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}
- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        [_iconImgView setImage:IMAGE(@"fire")];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}
- (UIImageView *)topImgView
{
    if (!_topImgView)
    {
        _topImgView =[UIImageView new];
        [_topImgView setImage:IMAGE(@"lyjxbk")];
        _topImgView.contentMode=UIViewContentModeScaleAspectFill;
        _topImgView.clipsToBounds=YES;
    }
    return _topImgView;
}

- (UILabel *)hotLab
{
    if (!_hotLab)
    {
        _hotLab=[UILabel labelWithFont:PFSCBold(11) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    }
    return _hotLab;
}
- (UILabel *)userNameLab
{
    if (!_userNameLab)
    {
        _userNameLab=[UILabel labelWithFont:PFSCRegular(10) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _userNameLab.numberOfLines=0;
    }
    return _userNameLab;
}


@end
