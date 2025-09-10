//
//  EMOMessageHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOMessageHeadView.h"

@interface MessageHeadSingleView : UIView

@property(nonatomic,strong)UIImageView * topImgView;
//
//@property(nonatomic,strong)UILabel * userNameLab;
//
//@property(nonatomic,strong)UILabel * redLab;


@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UILabel * timeLab;

@property(nonatomic,strong)UILabel * numLab;

@end
@implementation MessageHeadSingleView

- (instancetype)init {
    if (self = [super init]) {
        self.backgroundColor = KClearColor;
        [self addSubview:self.iconImgView];
        [self addSubview:self.titleLab];
        [self addSubview:self.contentLab];
        [self addSubview:self.numLab];
        [self addSubview:self.timeLab];
        [self addSubview:self.topImgView];

        self.iconImgView.sd_resetLayout
        .topSpaceToView(self, 0)
        .centerXEqualToView(self)
        .heightIs(68)
        .widthEqualToHeight();

        
        self.titleLab.sd_resetLayout
        .bottomSpaceToView(self, 10)
        .leftSpaceToView(self, 10)
        .rightSpaceToView(self, 10)
        .heightIs(20);
        
        
//        self.topImgView.sd_resetLayout
//        .leftSpaceToView(self.titleLab, 4)
//        .centerYEqualToView(self.titleLab)
//        .heightIs(17)
//        .widthIs(53);
//
//        self.contentLab.sd_resetLayout
//        .topSpaceToView(self.titleLab, 0)
//        .leftSpaceToView(self.iconImgView, 15)
//        .heightRatioToView(self.iconImgView, .5);
//        [self.contentLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W-100];

//        self.timeLab.sd_resetLayout
//        .rightSpaceToView(self, 18)
//        .centerYEqualToView(self.titleLab)
//        .heightIs(20);
//        [self.timeLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];

        self.numLab.sd_resetLayout
        .topSpaceToView(self, 3)
        .leftSpaceToView(self.iconImgView, -24)
        .widthIs(20)
        .heightIs(20);
        self.numLab.circle=YES;

//
//        CGFloat height =(KSCREEN_W-50)/3*.602;
//        
//        self.topImgView.sd_resetLayout
//        .leftSpaceToView(self, 0)
//        .topSpaceToView(self, 0)
//        .rightSpaceToView(self, 0)
//        .heightIs(height);
//        [self addSubview:self.userNameLab];
//        self.userNameLab.sd_resetLayout
//        .leftSpaceToView(self, 0)
//        .topSpaceToView(self.topImgView, 0)
//        .rightSpaceToView(self, 0)
//        .heightIs(25);
//
//        [self addSubview:self.redLab];
//
//        self.redLab.sd_resetLayout
//        .bottomSpaceToView(self.topImgView, -14)
//        .leftSpaceToView(self.topImgView, -14)
//        .widthIs(17)
//        .heightEqualToWidth();
//        self.redLab.circle=YES;

    }
    return self;
}

- (UIImageView *)topImgView
{
    if (!_topImgView)
    {
        _topImgView =[UIImageView new];
        _topImgView.contentMode=UIViewContentModeScaleAspectFit;
        _topImgView.clipsToBounds=YES;
    }
    return _topImgView;
}
//
//- (UILabel *)userNameLab
//{
//    if (!_userNameLab)
//    {
//        _userNameLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#979797" textAlignment:NSTextAlignmentCenter];
//        _userNameLab.numberOfLines=0;
//    }
//    return _userNameLab;
//}
//- (UILabel *)redLab
//{
//    if (!_redLab)
//    {
//        _redLab=[UILabel labelWithFont:PFSCRegular(10) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
//        _redLab.backgroundColor=RedColor;
//    }
//    return _redLab;
//}

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _iconImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}
- (UILabel *)numLab
{
    if (!_numLab)
    {
        _numLab=[UILabel labelWithFont:PFSCRegular(10) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _numLab.backgroundColor=RedColor;
    }
    return _numLab;
}
- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab=[UILabel labelWithFont:PFSCRegular(10) textColor:@"#999999" textAlignment:NSTextAlignmentRight];
    }
    return _timeLab;
}

@end

@interface EMOMessageHeadView ()

@property(nonatomic,strong)UIView * listView;

@end

@implementation EMOMessageHeadView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
//        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mymessageheadbk")];
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mymenucell2")];

        imgView.contentMode = UIViewContentModeScaleToFill;
        [self addSubview:imgView];

        imgView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 16, 10, 16));
        
        [self addSubview:self.listView];
        self.listView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(10, 16, 10, 16));
//        self.listView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(<#CGFloat top#>, <#CGFloat left#>, <#CGFloat bottom#>, <#CGFloat right#>))
        [self creatListSubViews];
    }
    return self;
}
- (void)setSystemNum:(NSInteger)systemNum
{
    MessageHeadSingleView * view =[self.listView viewWithTag:1001];
    view.numLab.text = FORMAT(@"%d",systemNum);
    view.numLab.hidden = !systemNum;
}
- (void)setSystemContext:(NSString *)systemContext
{
    MessageHeadSingleView * view =[self.listView viewWithTag:1000];
    view.contentLab.text = systemContext;
}
- (void)setSystemTime:(NSString *)systemTime
{
    MessageHeadSingleView * view =[self.listView viewWithTag:1000];
    view.timeLab.text = systemTime;
}
- (void)setSystemOrderNum:(NSInteger)systemOrderNum
{
    MessageHeadSingleView * view =[self.listView viewWithTag:1000];
    view.numLab.text = FORMAT(@"%d",systemOrderNum);
    view.numLab.hidden = !systemOrderNum;
}
-(void)creatListSubViews
{
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
    NSArray * array =@[@"订单消息",@"系统通知",@"打招呼"];
    NSArray * imgArr =@[@"myxiaoxi",@"myxttz",@"mydzh"];
    NSMutableArray * views =[NSMutableArray array];
    WS(weakSelf);
    for (int a=0; a<array.count; a++)
    {
        MessageHeadSingleView * imageView =[MessageHeadSingleView new];
        imageView.iconImgView.image=IMAGE(FORMAT(@"%@",imgArr[a]));

        imageView.titleLab.text=array[a];
        imageView.tag=1000+a;
        imageView.numLab.hidden =YES;
        if (a==0)
        {
            imageView.titleLab.textColor=FCOLOR(@"#EEAAFF");
        }else if (a==1)
        {
            imageView.titleLab.textColor=FCOLOR(@"#FFE19D");
        }else
        {
            imageView.titleLab.textColor=FCOLOR(@"#9DFFB5");
        }

        [imageView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            MessageHeadSingleView * view =(MessageHeadSingleView *)gesture.view;
            if (weakSelf.tapActionBlock)
            {
                weakSelf.tapActionBlock(view.titleLab.text);
            }
        }];

        [self.listView addSubview:imageView];

        imageView.sd_layout.heightIs(86);
        [views addObject:imageView];
        
    }
    [self.listView setupAutoWidthFlowItems:views withPerRowItemsCount:3 verticalMargin:0 horizontalMargin:0 verticalEdgeInset:0 horizontalEdgeInset:0];

}


- (UIView *)listView
{
    if (!_listView) {
        _listView=[UIView new];
    }
    return _listView;
}


@end
