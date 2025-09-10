//
//  EMORoundItemView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMORoundItemView.h"

@interface EMORoundItemView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * imgView;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * titleLab;
/** <#statements#>  */
@property (nonatomic, strong) UIView   * view;

@end

@implementation EMORoundItemView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        UIImageView *bgImg = [[UIImageView alloc]init];
        bgImg.contentMode = 2;
        bgImg.image=IMAGE(@"myjlitem");
        [self addSubview:bgImg];
        [bgImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(48, 48));
            make.top.mas_equalTo(40);
            make.centerX.mas_equalTo(0);
        }];

        _imgView = [[UIImageView alloc]init];
        _imgView.contentMode = 2;
        [bgImg addSubview:_imgView];
        
        UIView *view = UIView.new;
        [self addSubview:view];
        _view = view;
//
//        UIImageView *priceImg = [UIImageView.alloc initWithImage:IMAGE(@"EMO_ diamond_img_1")];
//        [view addSubview:priceImg];
//
        UILabel *priceLab = [UILabel labelWithText:@"100" font:PFSCMedium(10) textColor:@"#D2CEFF" textAlignment:0];
        [view addSubview:priceLab];
        _titleLab = priceLab;
        
        [_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(44, 44));
            make.top.mas_equalTo(2);
            make.centerX.mas_equalTo(0);
        }];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.top.mas_equalTo(bgImg.mas_bottom).offset(6);
        }];
        
//
//        [priceImg mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.size.mas_equalTo(SIZE(10, 10));
//            make.left.top.bottom.mas_equalTo(0);
//        }];
//
        [priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.left.right.mas_equalTo(0);
        }];
    }
    return self;
}

- (void)setModel:(EMOLotteryModel *)model{
    
    if (model.key_id == 10010) {
        _imgView.image = IMAGE(model.icon);
    }else{
        
        [_imgView emo_AFImage:model.icon placehoderImage:@" "];
        _titleLab.text=FORMAT(@"%ld",(long)model.price);
    }
}

@end
