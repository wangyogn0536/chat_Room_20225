//
//  EMOKuoLieARoomCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOKuoLieARoomCell.h"

@interface EMOKuoLieARoomCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UILabel * roomTitleLab;

@property(nonatomic,strong)UILabel * roomSubTitleLab;

@property(nonatomic,strong)UIImageView * roomIconView;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMOKuoLieARoomCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        self.contentView.backgroundColor=KClearColor;
        self.backgroundColor=KClearColor;

        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.bgView];

    [self.bgView addSubview:self.roomImgView];
    [self.bgView addSubview:self.roomTitleLab];
    [self.bgView addSubview:self.roomSubTitleLab];
    [self.bgView addSubview:self.roomIconView];
    [self.bgView addSubview:self.numBtn];

}

-(void)setDataModel:(EMOBaseModel *)dataModel
{
    self.bgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .topSpaceToView(self.contentView, 5)
    .rightSpaceToView(self.contentView, 15);
    
    

    if ([dataModel isMemberOfClass:[EMOHomeRoomModel class]])
    {
        EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;
        [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@" "];

        self.roomTitleLab.text=KIFISNULL(model.room_name);
        self.roomSubTitleLab.text=KIFISNULL(model.note);

        if (!KStringIsNull(model.label_url))
        {
            NSArray * labArr =[model.label_url componentsSeparatedByString:@","];
            [self.roomIconView emo_AFImage:labArr.firstObject placehoderImage:@" "];
        }
        
        [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];
    }
    
    self.roomImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 6)
    .topSpaceToView(self.bgView, 16)
    .heightIs(64)
    .widthIs(64);
    self.roomImgView.circle=YES;
    
    
    self.roomIconView.sd_resetLayout
    .rightSpaceToView(self.bgView, 6)
    .topSpaceToView(self.bgView, 13)
    .heightIs(40)
    .widthIs(40);


    self.roomTitleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 10)
    .topEqualToView(self.roomImgView)
    .rightSpaceToView(self.roomIconView, 10)
    .autoHeightRatio(0);
    
    [self.roomTitleLab setMaxNumberOfLinesToShow:0];
    
    self.roomSubTitleLab.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 10)
    .topSpaceToView(self.roomTitleLab, 10)
    .rightSpaceToView(self.roomIconView, 10)
    .autoHeightRatio(0);

    [self.roomSubTitleLab setMaxNumberOfLinesToShow:2];

    
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 10)
    .topSpaceToView(self.roomIconView, 0)
    .heightIs(20)
    .widthIs(15+numW);
    
    [self.bgView setupAutoHeightWithBottomViewsArray:@[self.roomImgView,self.roomSubTitleLab] bottomMargin:13];
    
    self.bgView.cornerRadius=10;
    
    self.bgView.borderWidth=.5;
    self.bgView.borderColor=FCOLOR(@"#DDDDDD");

    [self setupAutoHeightWithBottomView:self.bgView bottomMargin:5];

}


#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
        _bgView.backgroundColor=WhiteColor;

    }
    return _bgView;
}

- (UIImageView *)roomImgView
{
    if (!_roomImgView)
    {
        _roomImgView =[UIImageView new];
        _roomImgView.contentMode=UIViewContentModeScaleAspectFill;
    }
    return _roomImgView;
}

- (UILabel *)roomTitleLab
{
    if (!_roomTitleLab)
    {
        _roomTitleLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
        _roomTitleLab.numberOfLines=0;
    }
    return _roomTitleLab;
}

- (UILabel *)roomSubTitleLab
{
    if (!_roomSubTitleLab)
    {
        _roomSubTitleLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
        _roomSubTitleLab.numberOfLines=2;

    }
    return _roomSubTitleLab;
}
- (UIImageView *)roomIconView
{
    if (!_roomIconView)
    {
        _roomIconView =[UIImageView new];
        _roomIconView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _roomIconView;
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
