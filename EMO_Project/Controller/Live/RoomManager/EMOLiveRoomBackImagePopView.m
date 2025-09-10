//
//  EMOLiveRoomBackImagePopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOLiveRoomBackImagePopView.h"

@interface RoomBackImgSingleView : UIView

@property (nonatomic, assign) BOOL  isChoose;

@property (nonatomic, strong) UIImageView   * imgV;

@property (nonatomic, strong) UIImageView   * chooseImgV;

@end

@implementation RoomBackImgSingleView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.imgV];
        [self.imgV mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.bottom.right.mas_equalTo(self);
        }];
        [self.imgV addSubview:self.chooseImgV];
        [self.chooseImgV mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(5);
            make.right.mas_equalTo(-5);
            make.size.mas_equalTo(SIZE(18, 18));
        }];
        [self.chooseImgV setHidden:YES];
    }
    return self;
}
- (void)setIsChoose:(BOOL)isChoose
{
    _isChoose=isChoose;
    [self.chooseImgV setHidden:!isChoose];
}
- (UIImageView *)imgV
{
    if (!_imgV)
    {
        _imgV=[UIImageView new];
        _imgV.contentMode=UIViewContentModeScaleAspectFill;
        _imgV.clipsToBounds=YES;
        _imgV.userInteractionEnabled=YES;
    }
    return _imgV;
}
- (UIImageView *)chooseImgV
{
    if (!_chooseImgV)
    {
        _chooseImgV=[UIImageView new];
        _chooseImgV.contentMode=UIViewContentModeScaleAspectFill;
        _chooseImgV.clipsToBounds=YES;
        _chooseImgV.userInteractionEnabled=YES;
        _chooseImgV.image=IMAGE(@"room_backImg_choose");
    }
    return _chooseImgV;
}
@end


@interface EMOLiveRoomBackImagePopView ()

@property (nonatomic, strong) UIScrollView   * scrollView;

@property (nonatomic, strong) NSString *  chooseImgStr;

@end

@implementation EMOLiveRoomBackImagePopView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.touchNoRespod=YES;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(0);
            make.height.mas_equalTo(258);
        }];
        

        UILabel * titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        titleLab.text=@"房间壁纸";
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.mainView);
            make.height.mas_equalTo(20);
            make.top.mas_equalTo(self.mainView).offset(15);
        }];
        UIButton * cancleBtn =[UIButton buttonWithTitle:@"取消" titleColor:@"#999999" font:PFSCRegular(12)];
        WS(weakSelf);
        [cancleBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf closeView];
        }];
        [self.mainView addSubview:cancleBtn];
        [cancleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(titleLab);
            make.left.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(40, 30));
        }];
        
        UIButton * submitBtn =[UIButton buttonWithTitle:@"保存" titleColor:@"#FFFFFF" font:PFSCRegular(12)];
        [submitBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf saveRoomDetailAction];
        }];
        [self.mainView addSubview:submitBtn];
        [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(titleLab);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 30));
        }];

        UIView * lineView =[UIView new];
        lineView.backgroundColor=FCOLOR(@"#413F57");
        
        [self.mainView addSubview:lineView];

        [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(46);
            make.right.left.mas_equalTo(self);
            make.height.mas_equalTo(.5);
        }];

        
        [self.mainView addSubview:self.scrollView];

        [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(10);
            make.right.mas_equalTo(-10);
            make.top.mas_equalTo(lineView.mas_bottom).offset(16);
            make.height.mas_equalTo(150);
        }];        
    }
    return self;
}
- (void)saveRoomDetailAction{
        
    if (KStringIsNull(self.chooseImgStr)) {
        HUD(@"还没选择图片哦");return;
    }
    
    if ([self.chooseImgStr isEqualToString:self.roomDetailModel.backimg_url])
    {
        [self closeView];
        return;
    }

    NSMutableDictionary *dict = @{}.mutableCopy;
    
    [dict setValue:KIFISNULL(self.chooseImgStr) forKey:@"backimg_url"];
    [dict setValue:@(self.roomDetailModel.room_id) forKey:@"room_id"];
    WS(weakSelf);
    [EMONetWork emo_post:api_room_update param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            weakSelf.roomDetailModel.backimg_url = weakSelf.chooseImgStr;
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomEditAction, @{@"model":weakSelf.roomDetailModel});
            [weakSelf closeView];
        }
    }];
    
}

- (void)setRoomDetailModel:(EMORoomModel *)roomDetailModel
{
    _roomDetailModel=roomDetailModel;
    if (!CheckArrayNull(roomDetailModel.backimg_list))
    {
        [self creatImageListSubView];
    }
}
-(void)creatImageListSubView
{
    for (RoomBackImgSingleView * img in self.scrollView.subviews)
    {
        [img removeFromSuperview];
    }
    WS(weakSelf);
    RoomBackImgSingleView * tempImgV;
    for (int a=0; a<self.roomDetailModel.backimg_list.count; a++) {
        EMORoomBackImgModel * model =self.roomDetailModel.backimg_list[a];
        
        RoomBackImgSingleView * imageV =[RoomBackImgSingleView new];
        [imageV.imgV emo_AFImage:model.img_url placehoderImage:@" "];
        
        if ([model.img_url isEqualToString:self.roomDetailModel.backimg_url]) {
            imageV.isChoose=YES;
            self.chooseImgStr=self.roomDetailModel.backimg_url;
        }
        imageV.tag=a+1000;
        [imageV addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            for (RoomBackImgSingleView * view in weakSelf.scrollView.subviews)
            {

                if (view.tag>=1000)
                {
                    view.isChoose=NO;
                    if (view.tag==gesture.view.tag)
                    {
                        view.isChoose=YES;
                        EMORoomBackImgModel * chooseM =weakSelf.roomDetailModel.backimg_list[gesture.view.tag-1000];

                        weakSelf.chooseImgStr=chooseM.img_url;
                    }
                }
            }

        }];
        [self.scrollView addSubview:imageV];
        if (!tempImgV)
        {
            [imageV setFrame:CGRectMake(0, 0, 95, 150)];
        }else
        {
            [imageV setFrame:CGRectMake(tempImgV.right+10,0, 95, 150)];
        }
        
        tempImgV=imageV;
    }
    
    [self.scrollView setContentSize:CGSizeMake(tempImgV.right, 150)];
}

- (UIScrollView *)scrollView{
    if (!_scrollView) {
        _scrollView = [[UIScrollView alloc]init];
        _scrollView.pagingEnabled = NO;
        _scrollView.showsHorizontalScrollIndicator = NO;
        _scrollView.bounces = YES;
        _scrollView.backgroundColor=KClearColor;
    }
    return _scrollView;
}

- (void)startAnimation
{
    
    [UIView animateWithDuration:0.2 animations:^{
        self.hidden = NO;
//        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}

@end
