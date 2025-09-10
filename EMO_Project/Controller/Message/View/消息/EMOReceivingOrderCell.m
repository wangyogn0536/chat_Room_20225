//
//  EMOReceivingOrderCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOReceivingOrderCell.h"

@interface ReceiveTextSingleView : UIView

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@end

@implementation ReceiveTextSingleView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.titleLab];
        [self addSubview:self.contentLab];
        
        self.titleLab.sd_layout
        .leftSpaceToView(self, 15)
        .centerYEqualToView(self)
        .heightIs(23);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:100];
        
        self.contentLab.sd_layout
        .leftSpaceToView(self.titleLab, 0)
        .rightSpaceToView(self, 15)
        .centerYEqualToView(self)
        .heightIs(23);
        
    }
    return self;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#888888" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#444444" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}


@end

@interface EMOReceivingOrderCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel * userTitleLab;

@property(nonatomic,strong)UILabel * fristLab;

@property(nonatomic,strong)UIImageView * emptyImgView;

@property(nonatomic,strong)UIImageView * tipImgView;

@property(nonatomic,strong)UILabel * tipTitleLab;

@property(nonatomic,strong)UIView * lineView;


@property(nonatomic,strong)ReceiveTextSingleView * typeView;

@property(nonatomic,strong)ReceiveTextSingleView * wayView;

@property(nonatomic,strong)ReceiveTextSingleView * unitView;

@property(nonatomic,strong)ReceiveTextSingleView * numView;



@property(nonatomic,strong)UILabel * allLab;

@property(nonatomic,strong)UILabel * moneyLab;

@property(nonatomic,strong)UIImageView * unitImgView;

@property(nonatomic,strong)UILabel * timeLab;

@property(nonatomic,strong)UIButton * rightBtn;
@property(nonatomic,strong)UIButton * leftBtn;

@end

@implementation EMOReceivingOrderCell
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
    [self.contentView addSubview:self.bgView];
    [self.bgView addSubview:self.userImgView];
    [self.bgView addSubview:self.userTitleLab];
    [self.bgView addSubview:self.fristLab];
    [self.bgView addSubview:self.emptyImgView];
    [self.bgView addSubview:self.tipTitleLab];
    [self.bgView addSubview:self.tipImgView];
    [self.bgView addSubview:self.lineView];
    [self.bgView addSubview:self.typeView];
    [self.bgView addSubview:self.wayView];
    [self.bgView addSubview:self.unitView];
    [self.bgView addSubview:self.numView];
    [self.bgView addSubview:self.allLab];
    [self.bgView addSubview:self.moneyLab];

    [self.bgView addSubview:self.unitImgView];

    [self.bgView addSubview:self.timeLab];

    [self.bgView addSubview:self.rightBtn];
    [self.bgView addSubview:self.leftBtn];

}
-(void)setupViewsLayout
{

    self.bgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .rightSpaceToView(self.contentView, 15)
    .topSpaceToView(self.contentView, 10);


    self.userImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 15)
    .topSpaceToView(self.bgView, 20)
    .heightIs(46)
    .widthEqualToHeight();
    
    self.userImgView.circle=YES;
    
    self.userTitleLab.sd_resetLayout
    .centerYEqualToView(self.userImgView)
    .leftSpaceToView(self.userImgView, 10)
    .heightIs(20);
    [self.userTitleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    self.fristLab.sd_resetLayout
    .centerYEqualToView(self.userTitleLab)
    .leftSpaceToView(self.userTitleLab, 10)
    .heightIs(20);
    [self.fristLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    [self.fristLab setHidden:YES];

    self.emptyImgView.sd_resetLayout
    .topSpaceToView(self.bgView, 37)
    .rightSpaceToView(self.bgView, 15)
    .heightIs(61)
    .widthEqualToHeight();
    [self.emptyImgView setHidden:YES];

    self.tipTitleLab.sd_resetLayout
    .rightSpaceToView(self.bgView, 30)
    .centerYEqualToView(self.userImgView)
    .heightIs(20);
    [self.tipTitleLab setSingleLineAutoResizeWithMaxWidth:100];


    self.tipImgView.sd_resetLayout
    .centerYEqualToView(self.userImgView)
    .rightSpaceToView(self.tipTitleLab, 6)
    .heightIs(6)
    .widthEqualToHeight();
    

    self.lineView.sd_resetLayout
    .leftSpaceToView(self.bgView, 15)
    .rightSpaceToView(self.bgView, 15)
    .topSpaceToView(self.userImgView, 7)
    .heightIs(.5);
    

    self.typeView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .topSpaceToView(self.lineView, 10)
    .heightIs(23);


    self.wayView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .topSpaceToView(self.typeView, 5)
    .heightIs(23);


    self.unitView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .topSpaceToView(self.wayView, 5)
    .heightIs(23);


    self.numView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .topSpaceToView(self.unitView, 10)
    .heightIs(23);


    self.allLab.sd_resetLayout
    .leftSpaceToView(self.bgView, 15)
    .topSpaceToView(self.numView, 10)
    .heightIs(22);
    [self.allLab setSingleLineAutoResizeWithMaxWidth:100];

    self.moneyLab.sd_resetLayout
    .leftSpaceToView(self.allLab, 10)
    .centerYEqualToView(self.allLab)
    .heightIs(23);
    [self.moneyLab setSingleLineAutoResizeWithMaxWidth:100];

    self.unitImgView.sd_resetLayout
    .centerYEqualToView(self.moneyLab)
    .leftSpaceToView(self.moneyLab, 9)
    .heightIs(13)
    .widthEqualToHeight();


    self.timeLab.sd_resetLayout
    .leftSpaceToView(self.bgView, 15)
    .topSpaceToView(self.allLab, 0)
    .heightIs(14);
    [self.timeLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    self.rightBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 15)
    .topSpaceToView(self.numView, 15)
    .heightIs(33)
    .widthIs(73);
    
    self.leftBtn.sd_resetLayout
    .rightSpaceToView(self.rightBtn, 15)
    .centerYEqualToView(self.rightBtn)
    .heightIs(33)
    .widthIs(73);
    self.rightBtn.borderColor=FCOLOR(@"#999999");
    self.leftBtn.borderColor=FCOLOR(@"#999999");
    self.rightBtn.borderWidth=.5;
    self.rightBtn.circle=YES;
    self.leftBtn.circle=YES;
    self.leftBtn.borderWidth=.5;

    [self.bgView setupAutoHeightWithBottomView:self.leftBtn bottomMargin:25];

    self.bgView.cornerRadius=10;
    
    [self setupAutoHeightWithBottomView:self.bgView bottomMargin:0];
}
- (void)setOrderModel:(EMOOrderModel *)orderModel
{
    _orderModel=orderModel;
    [self setupViewsLayout];

    [self.userImgView sd_setImageWithURL:[NSURL URLWithString:orderModel.avatar] placeholderImage:DEFAULT_USER_HEADIMG];
    self.userTitleLab.text=orderModel.nickname;

    NSString * rightStr;
    NSString * leftStr;

    NSString * rightColor;
    NSString * leftColor;

    NSString * rightBorderColor;
    NSString * leftBorderColor;
    
    NSString * rightBKColor;
    NSString * leftBKColor;

    if (self.vcType==0)
    {
        [self.tipTitleLab setHidden:YES];
        [self.tipImgView setHidden:YES];
        if (orderModel.status==0)
        {
            rightStr=@"抢单";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";
            [self.rightBtn setAlpha:1];
            self.rightBtn.enabled=YES;
            [self.emptyImgView setHidden:YES];
        }else
        {
            rightStr=@"已过期";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";
            [self.rightBtn setAlpha:.37];
            self.rightBtn.enabled=NO;
            [self.emptyImgView setHidden:NO];
        }
    }else
    {
        if (orderModel.status==0)
        {
            [self.tipTitleLab setHidden:YES];
            [self.tipImgView setHidden:YES];
            rightStr=@"接受订单";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";

            leftStr=@"取消订单";
            leftColor=@"#999999";
            leftBorderColor=@"#999999";
            leftBKColor=@"#ffffff";

        }else if (orderModel.status==1)
        {
            [self.tipTitleLab setHidden:NO];
            [self.tipImgView setHidden:NO];
            self.tipTitleLab.text=@"服务中";
            [self.tipTitleLab setTextColor:FCOLOR(@"#12D61B")];

            [self.tipImgView setImage:IMAGE(@"订单服务中")];

        }else
        {
            [self.tipTitleLab setHidden:YES];
            [self.tipImgView setHidden:YES];

        }
        
    }

    self.typeView.contentLab.text=orderModel.order_title;
    self.wayView.contentLab.text=orderModel.order_type_name;
    self.unitView.contentLab.text=orderModel.unit;
    self.numView.contentLab.text=FORMAT(@"x%@",orderModel.num);
    
    self.moneyLab.text=orderModel.price;
    self.timeLab.text=orderModel.created_at;
    
    [self.rightBtn setTitle:rightStr forState:UIControlStateNormal];
    [self.rightBtn setBackgroundColor:FCOLOR(rightBKColor)];
    [self.rightBtn setTitleColor:FCOLOR(rightColor) forState:UIControlStateNormal];
    self.rightBtn.borderColor=FCOLOR(rightBorderColor);
    self.rightBtn.borderWidth=.5;
    self.rightBtn.circle=YES;
    self.leftBtn.circle=YES;
    self.leftBtn.borderWidth=.5;

    
    [self.leftBtn setTitle:leftStr forState:UIControlStateNormal];
    [self.leftBtn setBackgroundColor:FCOLOR(leftBKColor)];
    [self.leftBtn setTitleColor:FCOLOR(leftColor) forState:UIControlStateNormal];
    self.leftBtn.borderColor=FCOLOR(leftBorderColor);

    [self.rightBtn setHidden:KStringIsNull(rightStr)];
    [self.leftBtn setHidden:KStringIsNull(leftStr)];

}

#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=WhiteColor;
    }
    return _bgView;
}
- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        [_userImgView setImage:IMAGE(@"卡片-4")];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}
- (UILabel *)userTitleLab
{
    if (!_userTitleLab)
    {
        _userTitleLab=[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _userTitleLab;
}


- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        [_tipImgView setImage:IMAGE(@"卡片-4")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFill;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}

- (UILabel *)fristLab
{
    if (!_fristLab)
    {
        _fristLab=[UILabel labelWithFont:PFSCRegular(10) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
        _fristLab.text=@"*系统备注：新用户首单";
    }
    return _fristLab;
}

- (UIImageView *)emptyImgView
{
    if (!_emptyImgView)
    {
        _emptyImgView =[UIImageView new];
        [_emptyImgView setImage:IMAGE(@"过期icon")];
        _emptyImgView.contentMode=UIViewContentModeScaleAspectFill;
        _emptyImgView.clipsToBounds=YES;
    }
    return _emptyImgView;
}

- (UILabel *)tipTitleLab
{
    if (!_tipTitleLab)
    {
        _tipTitleLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#12D61B" textAlignment:NSTextAlignmentLeft];
    }
    return _tipTitleLab;
}
- (UIView *)lineView
{
    if (!_lineView)
    {
        _lineView=[UIView new];
        _lineView.backgroundColor=FCOLOR(@"#EFEFEF");
    }
    return _lineView;
}

- (ReceiveTextSingleView *)typeView
{
    if (!_typeView)
    {
        _typeView=[ReceiveTextSingleView new];
        _typeView.titleLab.text=@"订单类型：";
    }
    return _typeView;
}
- (ReceiveTextSingleView *)wayView
{
    if (!_wayView)
    {
        _wayView=[ReceiveTextSingleView new];
        _wayView.titleLab.text=@"陪伴方式：";
    }
    return _wayView;
}

- (ReceiveTextSingleView *)unitView
{
    if (!_unitView)
    {
        _unitView=[ReceiveTextSingleView new];
        _unitView.titleLab.text=@"订单单位：";
    }
    return _unitView;
}

- (ReceiveTextSingleView *)numView
{
    if (!_numView)
    {
        _numView=[ReceiveTextSingleView new];
        _numView.titleLab.text=@"订单金额：";
    }
    return _numView;
}

- (UILabel *)allLab
{
    if (!_allLab)
    {
        _allLab=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _allLab.text=@"总计";
    }
    return _allLab;
}
- (UILabel *)moneyLab
{
    if (!_moneyLab)
    {
        _moneyLab=[UILabel labelWithFont:PFSCMedium(21) textColor:@"#FF6080" textAlignment:NSTextAlignmentLeft];
        _moneyLab.text=@"0";
    }
    return _moneyLab;
}
- (UIImageView *)unitImgView
{
    if (!_unitImgView)
    {
        _unitImgView =[UIImageView new];
        [_unitImgView setImage:IMAGE(@"mine_jb")];
        _unitImgView.contentMode=UIViewContentModeScaleAspectFill;
        _unitImgView.clipsToBounds=YES;
    }
    return _unitImgView;

}
- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#888888" textAlignment:NSTextAlignmentLeft];
        _timeLab.text=@"总计";
    }
    return _timeLab;
}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn=[UIButton buttonWithTitle:@"" titleColor:@"#FFFFFF" font:PFSCRegular(13)];
        [_rightBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.touchActionBlock)
            {
                weakSelf.touchActionBlock(weakSelf.orderModel,button.titleLabel.text);
            }
        }];

    }
    return _rightBtn;
}
- (UIButton *)leftBtn
{
    if (!_leftBtn)
    {
        _leftBtn=[UIButton buttonWithTitle:@"" titleColor:@"#FFFFFF" font:PFSCRegular(13)];
        [_leftBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_leftBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.touchActionBlock)
            {
                weakSelf.touchActionBlock(weakSelf.orderModel,button.titleLabel.text);
            }
        }];

    }
    return _leftBtn;
}


@end
