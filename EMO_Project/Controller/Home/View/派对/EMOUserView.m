//
//  EMOUserView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOUserView.h"

#import "EMOYujianCardModel.h"

#import "EMORoomTagImageView.h"

@interface EMOUserView ()


@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)EMORoomTagImageView * iconImgView;


@property(nonatomic,strong)UIScrollView * userView;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMOUserView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self setupSubView];
        
        [self setupViewlayout];
    }
    return self;
}
-(void)setupSubView
{
    [self addSubview:self.roomImgView];

    [self addSubview:self.titleLab];
    [self addSubview:self.iconImgView];
    
    [self addSubview:self.userView];

    [self addSubview:self.numBtn];

}
-(void)setupViewlayout
{
    self.roomImgView.sd_resetLayout
    .leftSpaceToView(self, 10)
    .topSpaceToView(self, 0)
    .widthIs(90)
    .heightIs(85);
    
    self.roomImgView.cornerRadius=7;

    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 20)
    .topSpaceToView(self, 10)
    .rightSpaceToView(self, 30)
    .autoHeightRatio(0);

    [self.titleLab setMaxNumberOfLinesToShow:2];

    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 20)
    .topSpaceToView(self.titleLab, 7)
    .rightSpaceToView(self,15)
    .heightIs(16);

    
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self, 10)
    .bottomEqualToView(self.roomImgView)
    .heightIs(20)
    .widthIs(15+numW);
    
    self.userView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 20)
    .rightSpaceToView(self.numBtn, 10)
    .centerYEqualToView(self.numBtn)
    .heightIs(20);

    [self setupAutoHeightWithBottomView:self.roomImgView bottomMargin:0];

}

- (void)setDataModel:(EMOBaseModel *)dataModel
{
    
    EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;
    [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@" "];
    self.titleLab.text=KIFISNULL(model.room_name);

    if (!KStringIsNull(model.label_url))
    {
        NSArray * labArr =[model.label_url componentsSeparatedByString:@","];
        self.iconImgView.listArray=labArr;
    }

    [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];

    [self creatListSubViews:model.online_list];

    [self setupViewlayout];

}
-(void)creatListSubViews:(NSArray *)userArray
{
    for (UIView * view in self.userView.subviews)
    {
        [view removeFromSuperview];
    }
    UIImageView * tempImgView;
    for (int a=0; a<userArray.count; a++)
    {
        EMOUserInfoModel * userModel =userArray[a];
        UIImageView * imageView =[[UIImageView alloc] init];
        [imageView emo_AFImage:userModel.avatar placehoderImage:DEFAULT_USERHEAD];
        imageView.contentMode=UIViewContentModeScaleAspectFit;
        imageView.tag=a;
        [self.userView addSubview:imageView];
        
        if (!tempImgView)
        {
            imageView.sd_layout
            .leftSpaceToView(self.userView, 0)
            .centerYEqualToView(self.userView)
            .widthIs(18)
            .heightEqualToWidth();
        }else
        {
            imageView.sd_layout
            .leftSpaceToView(tempImgView, -5)
            .centerYEqualToView(self.userView)
            .widthIs(18)
            .heightEqualToWidth();
        }
        imageView.borderColor=WhiteColor;
        imageView.borderWidth=.5;
        imageView.circle=YES;
        tempImgView=imageView;
    }
    [self.userView setupAutoContentSizeWithRightView:tempImgView rightMargin:0];
}


- (UIImageView *)roomImgView
{
    if (!_roomImgView)
    {
        _roomImgView =[UIImageView new];
        _roomImgView.contentMode=UIViewContentModeScaleAspectFill;
        _roomImgView.clipsToBounds=YES;
    }
    return _roomImgView;
}
- (EMORoomTagImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[EMORoomTagImageView new];
    }
    return _iconImgView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UIScrollView *)userView
{
    if (!_userView)
    {
        _userView=[UIScrollView new];
    }
    return _userView;
}
- (UIButton *)numBtn
{
    if (!_numBtn)
    {
        _numBtn=[UIButton buttonWithTitle:@"0" titleColor:@"#333333" font:PFSCRegular(10)];
        [_numBtn setImage:IMAGE(@"fire") forState:UIControlStateNormal];
        
        [_numBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:5];
    }
    return _numBtn;
}

@end
