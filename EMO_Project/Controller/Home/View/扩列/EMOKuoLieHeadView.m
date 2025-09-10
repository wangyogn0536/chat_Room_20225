//
//  EMOKuoLieHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOKuoLieHeadView.h"

@interface EMOKuoLieHeadView ()

@property(nonatomic,strong)UIButton * titleBtn;

@property(nonatomic,strong)UIImageView * arrowImgView;

@property(nonatomic,strong)UIButton * creatBtn;

@end

@implementation EMOKuoLieHeadView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self addSubview:self.arrowImgView];
        [self addSubview:self.titleBtn];
        [self addSubview:self.creatBtn];

        [self.titleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.centerY.mas_equalTo(self);
            make.height.mas_equalTo(40);
            make.width.mas_equalTo(@(60));
        }];
        
        [self.arrowImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self);
            make.left.mas_equalTo(self.titleBtn.mas_right).offset(10);
            make.size.mas_equalTo(SIZE(6, 12));
        }];
        
        [self.creatBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self);
            make.right.mas_equalTo(-15);
            make.size.mas_equalTo(SIZE(82, 25));
        }];
    }
    return self;
}

- (void)setTitleStr:(NSString *)titleStr
{
    [self.titleBtn setTitle:titleStr forState:0];
    
    [self.titleBtn layoutIfNeeded];
}

- (UIImageView *)arrowImgView
{
    if (!_arrowImgView)
    {
        _arrowImgView =[[UIImageView alloc]initWithImage:IMAGE(@"downArrow")];
        _arrowImgView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _arrowImgView;
}

- (UIButton *)titleBtn
{
    if (!_titleBtn)
    {
        _titleBtn=[UIButton buttonWithTitle:@"筛选" titleColor:@"#333333" font:PFSCMedium(14)];
        [_titleBtn setImage:IMAGE(@"筛选icon") forState:UIControlStateNormal];
        
        [_titleBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:5];
        
        WS(weakSelf);
        [_titleBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.chooseBlock)
            {
                weakSelf.chooseBlock(0);
            }
        }];

    }
    return _titleBtn;
}

- (UIButton *)creatBtn
{
    if (!_creatBtn)
    {
        _creatBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_creatBtn setImage:IMAGE(@"创建房间") forState:UIControlStateNormal];
        WS(weakSelf);
        [_creatBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.chooseBlock)
            {
                weakSelf.chooseBlock(1);
            }
        }];
    }
    return _creatBtn;
}
@end
