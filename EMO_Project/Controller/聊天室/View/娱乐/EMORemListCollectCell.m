//
//  EMORemListCollectCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORemListCollectCell.h"

#import "EMORemUserView.h"

#import "DYMarqueeView.h"


@interface EMORemListCollectCell ()<DYMarqueeViewDelagete>

@property (strong, nonatomic) DYMarqueeView *marqueeView;

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * bgImgView;

@property(nonatomic,strong)UIImageView * roomBKView;

@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UIImageView * labImgView;

@property(nonatomic,strong)UIImageView * userAvatarView;
@property(nonatomic,strong)EMORemUserView * userListView;


@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UIImageView * signBkView;

@property(nonatomic,strong)UILabel * signLab;

@property(nonatomic,strong)UIButton * numBtn;

@end

@implementation EMORemListCollectCell
- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.bgView];
    [self.bgView addSubview:self.bgImgView];

    [self.bgView addSubview:self.roomBKView];
    [self.roomBKView addSubview:self.roomImgView];

    [self.bgView addSubview:self.titleLab];
    
    [self.bgView addSubview:self.labImgView];

    [self.bgView addSubview:self.signBkView];
    [self.signBkView addSubview:self.signLab];

    
    [self.bgView addSubview:self.userAvatarView];
    [self.bgView addSubview:self.marqueeView];

    
    [self.bgView addSubview:self.numBtn];

}
-(void)setDataModel:(EMOBaseModel *)dataModel
{

    _dataModel=dataModel;
    if ([dataModel isMemberOfClass:[EMORoomsModel class]])
    {
        EMORoomsModel * model =(EMORoomsModel *)dataModel;
        [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@""];
        [self.userAvatarView emo_AFImage:model.creater.avatar placehoderImage:DEFAULT_USERHEAD];
        self.titleLab.text=KIFISNULL(model.room_name);
        
        [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];

        CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                        font:self.numBtn.titleLabel.font];
        self.numBtn.sd_resetLayout
        .rightSpaceToView(self.bgView, 30)
        .centerYEqualToView(self.userAvatarView)
        .heightIs(20)
        .widthIs(15+numW);

    }else if ([dataModel isMemberOfClass:[EMOHomeRoomModel class]])
    {
        EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;
        [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@""];
        [self.userAvatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
        self.titleLab.text=KIFISNULL(model.room_name);

        if (!KStringIsNull(model.label_url))
        {
            NSArray * labArr =[model.label_url componentsSeparatedByString:@","];
            [self.labImgView emo_AFImage:labArr.firstObject placehoderImage:@""];
        }

        
        if (KStringIsNull(model.note))
        {
            self.signLab.text=@"该房间暂无个签";
        }else
        {
            self.signLab.text=model.note;
        }
        [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];
    }
    [self.marqueeView reloadData];
    [self.marqueeView startScroll];

    [self setUILayout];
}
-(void)setUILayout
{
    self.bgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);

    self.bgImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 56)
    .centerYEqualToView(self.bgView)
    .rightSpaceToView(self.bgView, 16)
    .heightIs(88);

    self.roomBKView.sd_resetLayout
    .leftSpaceToView(self.bgView, 12)
    .topSpaceToView(self.bgView, 0)
    .widthIs(96)
    .heightIs(96);

    self.roomImgView.sd_resetLayout
    .centerXEqualToView(self.roomBKView)
    .centerYEqualToView(self.roomBKView)
    .widthIs(82)
    .heightIs(82);
    self.roomImgView.cornerRadius=41;

    
    self.labImgView.sd_resetLayout
    .topSpaceToView(self.bgView, 17)
    .rightSpaceToView(self.bgView, 27)
    .widthIs(49)
    .heightIs(22);

    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.roomBKView, 18)
    .topSpaceToView(self.bgView, 10)
    .rightSpaceToView(self.labImgView, 10)
    .autoHeightRatio(0);


    [self.titleLab setMaxNumberOfLinesToShow:1];

    self.signBkView.sd_resetLayout
    .leftSpaceToView(self.roomBKView, 18)
    .centerYEqualToView(self.bgView)
    .rightSpaceToView(self.bgView, 80)
    .heightIs(21);

    self.signLab.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 10, 0, 10));

    self.userAvatarView.sd_resetLayout
    .leftSpaceToView(self.roomBKView, 18)
    .topSpaceToView(self.signBkView, 10)
    .heightIs(18)
    .widthIs(18);
    self.userAvatarView.circle=YES;
    
//    self.userListView.sd_resetLayout
//    .leftSpaceToView(self.userAvatarView, 5)
//    .centerYEqualToView(self.userAvatarView)
//    .heightIs(18)
//    .widthIs(75);
    
    CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                    font:self.numBtn.titleLabel.font];
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 30)
    .centerYEqualToView(self.userAvatarView)
    .heightIs(20)
    .widthIs(35+numW);
    
}


- (NSInteger)numberOfMarqueeView:(DYMarqueeView *)marqueeView {
    return 2;
}
- (UIView *)marqueeView:(DYMarqueeView *)marqueeView cellViewWithIndexPath:(NSIndexPath *)indexPath {
    EMORemUserView *cell = [marqueeView dequeueReusableCellWithIndexPath:indexPath];
    if (!cell) {
        cell = [[EMORemUserView alloc] init];
    }
    cell.dataModel = self.dataModel;
    return cell;
}

- (CGFloat)marqueeView:(DYMarqueeView *)marqueeView widthCellWithIndex:(NSInteger)index
{
    return 72;
}


- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
        _bgImgView =[UIImageView new];
        _bgImgView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImgView.clipsToBounds=YES;
        [_bgImgView setImage:IMAGE(@"mylistcellbk")];
    }
    return _bgImgView;
}

- (UIImageView *)roomBKView
{
    if (!_roomBKView)
    {
        _roomBKView =[UIImageView new];
        _roomBKView.contentMode=UIViewContentModeScaleAspectFill;
        [_roomBKView setImage:IMAGE(@"myroomheadbk")];
    }
    return _roomBKView;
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
- (UIImageView *)labImgView
{
    if (!_labImgView)
    {
        _labImgView =[UIImageView new];
        _labImgView.contentMode=UIViewContentModeScaleAspectFill;
        _labImgView.clipsToBounds=YES;
    }
    return _labImgView;
}


- (UIImageView *)userAvatarView
{
    if (!_userAvatarView)
    {
        _userAvatarView =[UIImageView new];
        _userAvatarView.contentMode=UIViewContentModeScaleAspectFill;
        _userAvatarView.clipsToBounds=YES;
    }
    return _userAvatarView;
}
- (DYMarqueeView *)marqueeView
{
    if (!_marqueeView)
    {
        _marqueeView=[[DYMarqueeView alloc] initWithFrame:CGRectMake(150, 68, 72, 18) ScrollDirection:DYScrollDirectionLeft];
        _marqueeView.clipsToBounds=YES;
        _marqueeView.delegate=self;
    }
    return _marqueeView;
}
- (EMORemUserView *)userListView
{
    if (!_userListView)
    {
        _userListView =[EMORemUserView new];
    }
    return _userListView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(16) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

- (UIImageView *)signBkView
{
    if (!_signBkView)
    {
        _signBkView =[UIImageView new];
        _signBkView.contentMode=UIViewContentModeScaleAspectFill;
        [_signBkView setImage:IMAGE(@"mysignbk")];
    }
    return _signBkView;
}

- (UILabel *)signLab
{
    if (!_signLab)
    {
        _signLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    }
    return _signLab;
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
- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=KClearColor;
    }
    return _bgView;
}

@end
