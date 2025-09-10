//
//  EMOOrderDetailBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOOrderDetailBottomView.h"

@interface EMOOrderDetailBottomView ()

@property(nonatomic,strong)UILabel * allLab;

@property(nonatomic,strong)UILabel * moneyLab;

@property(nonatomic,strong)UIImageView * unitImgView;

@property(nonatomic,strong)UIButton * rightBtn;

@property(nonatomic,strong)UIButton * leftBtn;

@end

@implementation EMOOrderDetailBottomView
- (instancetype)init
{
    self = [super init];
    if (self) {
        [self setupSubViews];
        [self setupViewsLayout];
        
    }
    return self;
}

-(void)setupSubViews
{
    [self addSubview:self.allLab];
    [self addSubview:self.moneyLab];

    [self addSubview:self.unitImgView];

    [self addSubview:self.rightBtn];
    [self addSubview:self.leftBtn];

}
-(void)setupViewsLayout
{
    self.allLab.sd_resetLayout
    .leftSpaceToView(self, 15)
    .topSpaceToView(self, 15)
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



    self.rightBtn.sd_resetLayout
    .rightSpaceToView(self, 15)
    .centerYEqualToView(self.moneyLab)
    .heightIs(30)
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

    
}

- (void)setOrderModel:(EMOOrderModel *)orderModel
{
    _orderModel=orderModel;
    
    self.moneyLab.text=self.orderModel.price;
    BOOL isBoss =orderModel.play_user_id.integerValue==USER.info.user_id?NO:YES;
    NSString * rightStr;
    NSString * leftStr;

    NSString * rightColor;
    NSString * leftColor;

    NSString * rightBorderColor;
    NSString * leftBorderColor;
    
    NSString * rightBKColor;
    NSString * leftBKColor;

    
    if (self.orderModel.status==0)
    {
        if (isBoss)
        {
            rightStr=@"取消订单";
            rightBorderColor=@"#999999";
            rightColor=@"#999999";
            rightBKColor=@"#ffffff";
        }else
        {
            rightStr=@"接受订单";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";

            leftStr=@"取消订单";
            leftColor=@"#999999";
            leftBorderColor=@"#999999";
            leftBKColor=@"#ffffff";
        }
    }else if (self.orderModel.status==1)
    {
        if (isBoss)
        {
            rightStr=@"完成订单";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";

            leftStr=@"投诉";
            leftColor=@"#999999";
            leftBorderColor=@"#999999";
            leftBKColor=@"#ffffff";
        }else
        {
            rightStr=@"取消订单";
            rightBorderColor=@"#CCCCCC";
            rightColor=@"#999999";
            rightBKColor=@"#ffffff";
        }

    }else if (self.orderModel.status==2)
    {
        if (isBoss)
        {
            rightStr=@"再来一单";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";

        }else
        {
            rightStr=@"联系TA";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";
        }

    }else if (self.orderModel.status==3)
    {
        if (isBoss)
        {
            rightStr=@"再来一单";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";
        }else
        {
            rightStr=@"联系TA";
            rightBorderColor=@"#916BFE";
            rightColor=@"#ffffff";
            rightBKColor=@"#916BFE";
        }
    }

    
    [self.rightBtn setTitle:rightStr forState:UIControlStateNormal];
    [self.rightBtn setBackgroundColor:FCOLOR(rightBKColor)];
    [self.rightBtn setTitleColor:FCOLOR(rightColor) forState:UIControlStateNormal];
    self.rightBtn.borderColor=FCOLOR(rightBorderColor);
    
    
    [self.leftBtn setTitle:leftStr forState:UIControlStateNormal];
    [self.leftBtn setBackgroundColor:FCOLOR(leftBKColor)];
    [self.leftBtn setTitleColor:FCOLOR(leftColor) forState:UIControlStateNormal];
    self.leftBtn.borderColor=FCOLOR(leftBorderColor);

    [self.leftBtn setHidden:KStringIsNull(leftStr)];

}

#pragma mark lazy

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
        [_unitImgView setImage:IMAGE(@"卡片-4")];
        _unitImgView.contentMode=UIViewContentModeScaleAspectFill;
        _unitImgView.clipsToBounds=YES;
    }
    return _unitImgView;

}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn=[UIButton buttonWithTitle:@"完成订单" titleColor:@"#FFFFFF" font:PFSCRegular(13)];
        [_rightBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock(button.titleLabel.text);
            }
        }];

    }
    return _rightBtn;
}
- (UIButton *)leftBtn
{
    if (!_leftBtn)
    {
        _leftBtn=[UIButton buttonWithTitle:@"取消订单" titleColor:@"#FFFFFF" font:PFSCRegular(13)];
        [_leftBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_leftBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock(button.titleLabel.text);
            }
        }];
    }
    return _leftBtn;
}

@end
