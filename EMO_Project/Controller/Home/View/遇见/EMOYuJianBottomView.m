//
//  EMOYuJianBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOYuJianBottomView.h"

@interface EMOYuJianBottomView ()

@property(nonatomic,strong)UIImageView * bgImgView;

@property(nonatomic,strong)UIButton * titleBtn;
@property(nonatomic,strong)UILabel * priceLab;

@property(nonatomic,strong)UIView * lineView;


@end

@implementation EMOYuJianBottomView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.bgImgView];
        self.bgImgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        
        [self.bgImgView addSubview:self.lineView];
        [self.bgImgView addSubview:self.titleBtn];
        [self.bgImgView addSubview:self.priceLab];
        
        self.lineView.sd_layout
        .centerYEqualToView(self.bgImgView)
        .leftEqualToView(self.bgImgView)
        .rightEqualToView(self.bgImgView)
        .heightIs(CGFLOAT_MIN);
        
        self.titleBtn.sd_layout
        .leftSpaceToView(self.bgImgView,40)
        .rightSpaceToView(self.bgImgView,40)
        .bottomSpaceToView(self.lineView, 0)
        .heightIs(25);
        
        self.priceLab.sd_layout
        .leftSpaceToView(self.bgImgView,40)
        .rightSpaceToView(self.bgImgView,40)
        .topSpaceToView(self.lineView, 0)
        .heightIs(25);

    }
    return self;
}

- (void)setCardModel:(EMOYujianCardModel *)cardModel
{
    _cardModel =cardModel;
    
    if (!self.is_order)
    {
        NSString * oldPirceStr =FORMAT(@"原价%@金币",KIFISNULLRTZERO(cardModel.price));
        NSString * string =FORMAT(@"首单%@金币  %@",KIFISNULLRTZERO(cardModel.first_price),oldPirceStr);
        
        NSMutableAttributedString *attribtStr = [[NSMutableAttributedString alloc]initWithString:string];

        [attribtStr addAttribute:NSForegroundColorAttributeName value:FCOLOR(@"#666666") range:[string rangeOfString:oldPirceStr]];

        [attribtStr addAttribute:NSStrikethroughStyleAttributeName value:[NSNumber numberWithInteger:NSUnderlineStyleSingle] range:[string rangeOfString:oldPirceStr]];
        
        [self.priceLab setAttributedText:attribtStr];
    }else
    {
        NSMutableAttributedString *attribtStr = [[NSMutableAttributedString alloc]initWithString:FORMAT(@"%@金币",cardModel.price)];

        [self.priceLab setAttributedText:attribtStr];
    }
}
- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
        _bgImgView=[[UIImageView alloc]initWithImage:IMAGE(@"按钮")];
        _bgImgView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImgView.clipsToBounds=YES;
        _bgImgView.userInteractionEnabled=YES;
        WS(weakSelf);
        [_bgImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (weakSelf.tapActionBlock)
            {
                weakSelf.tapActionBlock();
            }
        }];

    }
    return _bgImgView;
}

- (UIButton *)titleBtn
{
    if (!_titleBtn)
    {
        _titleBtn=[UIButton buttonWithTitle:@"立即匹配" titleColor:@"#FFACFA" font:PFSCMedium(16)];
        [_titleBtn setImage:IMAGE(@"电话icon") forState:UIControlStateNormal];
        _titleBtn.userInteractionEnabled=NO;

        [_titleBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:3];
    }
    return _titleBtn;
}
- (UILabel *)priceLab
{
    if (!_priceLab)
    {
        _priceLab=[UILabel labelWithFont:PFSCMedium(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
    }
    return _priceLab;
}

- (UIView *)lineView
{
    if (!_lineView)
    {
        _lineView=[UIView new];
        _lineView.backgroundColor=KClearColor;
    }
    return _lineView;
}

@end
