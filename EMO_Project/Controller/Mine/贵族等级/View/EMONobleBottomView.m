//
//  EMONobleBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMONobleBottomView.h"

@interface EMONobleBottomView ()

@property (nonatomic, strong) UILabel   * titleLab;

@property (nonatomic, strong) UILabel   * subTitleLab;

@property (nonatomic, strong) UILabel   * contentLab;

@property (nonatomic, strong) UIButton   * buyBtn;


@end

@implementation EMONobleBottomView
- (instancetype)init
{
    self = [super init];
    if (self) {
        self.backgroundColor = FCOLOR(@"#2F302F");

        UIButton *buyBtn = [UIButton creatNormalButton:FCOLOR(@"#333333") contentAlig:0 font:PFSCRegular(14) title:@""];
        buyBtn.backgroundColor = FCOLOR(@"#F0D39E");
        buyBtn.tag = 2;
        [buyBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:buyBtn];
        _buyBtn = buyBtn;

        [buyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(25);
            make.right.mas_equalTo(-20);
            make.height.mas_equalTo(32);
            make.width.mas_equalTo(80);
        }];

        buyBtn.cornerRadius=16;
        
        [self addSubview:self.titleLab];

        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(20);
            make.left.mas_equalTo(22);
            make.height.mas_equalTo(22);
        }];
        
        [self addSubview:self.subTitleLab];

        [self.subTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self.titleLab);
            make.left.mas_equalTo(self.titleLab.mas_right).offset(10);
            make.height.mas_equalTo(22);
        }];
        
        [self addSubview:self.contentLab];

        [self.contentLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.titleLab.mas_bottom).offset(2);
            make.left.mas_equalTo(22);
            make.height.mas_equalTo(19);
        }];
        

                
}
    
    return self;
}

- (void)setModel:(EMONobleModel *)model
{
    _model=model;
    self.titleLab.text=FORMAT(@"贵族 %@金币/月",model.price);
    self.subTitleLab.text=FORMAT(@"返还%@金币/月",model.return_num);
    self.contentLab.text=FORMAT(@"续费 %@金币/月 返还%@金币",model.renew_price,model.renew_return_num);
    [self.buyBtn setTitle:model.is_buy?@"续费贵族":@"开通贵族" forState:0];
    
}
- (void)buttonAction:(UIButton *)sender
{
    if (self.buyBlock) {
        self.buyBlock();
    }
}


- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}
- (UILabel *)subTitleLab
{
    if (!_subTitleLab)
    {
        _subTitleLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#F0D39E" textAlignment:NSTextAlignmentCenter];
    }
    return _subTitleLab;
}
- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _contentLab;
}

@end
