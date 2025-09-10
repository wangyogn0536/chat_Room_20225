//
//  EMORecommentCollectCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecommentCollectCell.h"

#import "EMORemUserView.h"

#import "DYMarqueeView.h"

@interface EMORecommentCollectCell ()<DYMarqueeViewDelagete>

@property (strong, nonatomic) DYMarqueeView *marqueeView;

@property(nonatomic,strong)UIImageView * roomImgView;

@property(nonatomic,strong)UIImageView * coverImgView;
@property(nonatomic,strong)UILabel * roomNameLab;

@property(nonatomic,strong)EMORemUserView * userListView;

@property(nonatomic,strong)UIButton * numBtn;

@property(nonatomic,strong)UIImageView * labImgView;

//@property(nonatomic,strong)UILabel * topLab;



@end

@implementation EMORecommentCollectCell
- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.roomImgView];

    self.roomImgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);

    self.roomImgView.cornerRadius=15;

    [self.roomImgView addSubview:self.labImgView];
    self.labImgView.sd_resetLayout
    .topSpaceToView(self.roomImgView, 7)
    .rightSpaceToView(self.roomImgView, 7)
    .widthIs(49)
    .heightIs(22);

    [self.roomImgView addSubview:self.coverImgView];

    self.coverImgView.sd_resetLayout
    .leftSpaceToView(self.roomImgView, 0)
    .rightSpaceToView(self.roomImgView, 0)
    .bottomSpaceToView(self.roomImgView, 0)
    .heightIs(41);

    [self.coverImgView addSubview:self.marqueeView];

//    self.userListView.sd_resetLayout
//    .leftSpaceToView(self.coverImgView, 10)
//    .bottomSpaceToView(self.coverImgView, 3)
//    .heightIs(18)
//    .widthIs(72);

    [self.roomNameLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];
    
    [self.coverImgView addSubview:self.roomNameLab];

    self.roomNameLab.sd_resetLayout
    .leftSpaceToView(self.coverImgView, 10)
    .topSpaceToView(self.coverImgView, 0)
    .heightIs(20);
    
    [self.roomNameLab setSingleLineAutoResizeWithMaxWidth:130];

    [self.coverImgView addSubview:self.numBtn];

    
    self.numBtn.sd_resetLayout
    .rightSpaceToView(self.coverImgView, 10)
    .centerYEqualToView(self.coverImgView)
    .heightIs(20)
    .widthIs(30);


}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    _dataModel=dataModel;
    if ([dataModel isMemberOfClass:[EMOHomeRoomModel class]])
    {
        EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;
        self.roomNameLab.text=KIFISNULL(model.room_name);
//        self.topLab.text=FORMAT(@"ID:%ld",(long)model.room_id);

        if (!KStringIsNull(model.label_url))
        {
            NSArray * labArr =[model.label_url componentsSeparatedByString:@","];
            [self.labImgView emo_AFImage:labArr.firstObject placehoderImage:@""];
        }
        [self.roomImgView emo_AFImage:model.cover_url placehoderImage:@""];

        [self.numBtn setTitle:model.heat > 10000? FORMAT(@"%.1fw",model.heat/10000.0) : IntToString(model.heat) forState:0];

        CGFloat numW =[NSString getTextWidth:self.numBtn.titleLabel.text
                                        font:self.numBtn.titleLabel.font];
        self.numBtn.sd_resetLayout
            .rightSpaceToView(self.coverImgView, 10)
            .centerYEqualToView(self.coverImgView)
        .heightIs(20)
        .widthIs(15+numW);
        [self.marqueeView reloadData];
        [self.marqueeView startScroll];

    }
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

- (UIImageView *)coverImgView
{
    if (!_coverImgView)
    {
        _coverImgView =[UIImageView new];
        [_coverImgView setImage:IMAGE(@"mypubucover")];
        _coverImgView.contentMode=UIViewContentModeScaleAspectFill;
        _coverImgView.clipsToBounds=YES;
    }
    return _coverImgView;
}

- (UILabel *)roomNameLab
{
    if (!_roomNameLab)
    {
        _roomNameLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
        _roomNameLab.numberOfLines=0;
    }
    return _roomNameLab;
}

- (EMORemUserView *)userListView
{
    if (!_userListView)
    {
        _userListView =[EMORemUserView new];
    }
    return _userListView;
}
- (DYMarqueeView *)marqueeView
{
    if (!_marqueeView)
    {
        _marqueeView=[[DYMarqueeView alloc] initWithFrame:CGRectMake(10, 20, 72, 18) ScrollDirection:DYScrollDirectionLeft];
        _marqueeView.clipsToBounds=YES;

        _marqueeView.delegate=self;
    }
    return _marqueeView;
}

- (UIButton *)numBtn
{
    if (!_numBtn)
    {
        _numBtn=[UIButton buttonWithTitle:@"0" titleColor:@"#FF7E7A" font:PFSCRegular(14)];
        [_numBtn setImage:IMAGE(@"fire") forState:UIControlStateNormal];
        
        [_numBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:5];
    }
    return _numBtn;
}

@end
