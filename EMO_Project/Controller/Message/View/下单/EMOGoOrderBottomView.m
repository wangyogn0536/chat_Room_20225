//
//  EMOGoOrderBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOGoOrderBottomView.h"

@interface EMOGoOrderBottomView ()

@property(nonatomic,strong)UILabel * allLab;

@property(nonatomic,strong)UILabel * moneyLab;

@property(nonatomic,strong)UIImageView * unitImgView;

@property(nonatomic,strong)UIButton * rightBtn;

@property(nonatomic,strong)UIButton * leftBtn;

@end

@implementation EMOGoOrderBottomView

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

}
- (void)setModel:(EMOSkillModel *)model
{
    _model=model;
    self.moneyLab.text=model.set_price;
}
- (void)setNumberStr:(NSString *)numberStr
{
    self.moneyLab.text=FORMAT(@"%ld",self.model.set_price.integerValue*numberStr.integerValue);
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
        
    self.rightBtn.circle=YES;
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
        [_unitImgView setImage:IMAGE(@"mine_jb")];
        _unitImgView.contentMode=UIViewContentModeScaleAspectFill;
        _unitImgView.clipsToBounds=YES;
    }
    return _unitImgView;

}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn=[UIButton buttonWithTitle:@"立即下单" titleColor:@"#FFFFFF" font:PFSCRegular(13)];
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


@end
