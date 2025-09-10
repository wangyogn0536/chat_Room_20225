//
//  EMOShopBuyBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOShopBuyBottomView.h"

@interface EMOShopBuyBottomView ()

@property (nonatomic, strong) UILabel   * titleLab;

@property (nonatomic, strong) UIButton   * xufeiBtn;

@property (nonatomic, strong) UIButton   * buyBtn;

@property (nonatomic, strong) EMODecorateModel   * model;

/** 我的背包  */
@property (nonatomic, assign) BOOL    isMyBox;

@end

@implementation EMOShopBuyBottomView
- (instancetype)initType:(BOOL)isBox
{
    self = [super init];
    if (self) {
        self.isMyBox=isBox;
        
        UIButton *buyBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(16) title:isBox?@"立即穿戴":@"购买"];
        buyBtn.backgroundColor = FCOLOR(@"#916BFE");
        buyBtn.tag = 2;
        [buyBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:buyBtn];
        _buyBtn = buyBtn;

        [buyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-kSafeBottomSpace);
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.height.mas_equalTo(44);
        }];

        buyBtn.cornerRadius=22;
        
        UILabel *titleLab = [UILabel labelWithText:@"" font:PFSCRegular(12) textColor:@"#333333" textAlignment:0];
        [self addSubview:titleLab];
        _titleLab = titleLab;
        titleLab.hidden = !isBox;

        UIButton *giftBtn = [UIButton buttonWithTitle:@"续费" titleColor:@"#916BFE" font:PFSCRegular(12)];
        [giftBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        giftBtn.tag = 1;
        giftBtn.backgroundColor = KClearColor;
        [self addSubview:giftBtn];
        _xufeiBtn=giftBtn;
        giftBtn.hidden = !isBox;
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self);
            make.bottom.mas_equalTo(self.buyBtn.mas_top).offset(-10);
            make.height.mas_equalTo(20);
        }];
        
        [giftBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(titleLab);
            make.left.mas_equalTo(titleLab.mas_right).offset(5);
            make.height.mas_equalTo(20);
        }];
    

                
        
        self.backgroundColor = UIColor.whiteColor;
        self.layer.shadowOffset = CGSizeMake(0,0);//阴影偏移量。有值是向下向右偏移
        self.layer.shadowOpacity = 0.4; //阴影透明度
        self.layer.shadowColor = FCOLOR(@"#B2B2B2").CGColor; //阴影颜色
    }
    
    return self;
}
-(void)setChooseAction:(EMODecorateModel *)model
{
    if (model.is_use&&self.isMyBox) {
        [_buyBtn setTitle:@"取消穿戴" forState:0];
    }else{
        [_buyBtn setTitle:@"穿戴" forState:0];
    }

    _titleLab.text=FORMAT(@"%@到期",model.end_time);
}

- (void)buttonAction:(UIButton *)sender
{
    if (self.isMyBox) {
        if (self.boxUserActionBlock)
        {
            self.boxUserActionBlock(sender.titleLabel.text,sender.tag);
        }
    }else
    {
        if (self.chooseActionBlock)
        {
            self.chooseActionBlock(sender.tag);
        }
    }
}

@end
