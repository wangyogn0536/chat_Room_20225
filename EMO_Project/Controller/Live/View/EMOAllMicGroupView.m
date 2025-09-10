//
//  EMOAllMicGroupView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/8.
//

#import "EMOAllMicGroupView.h"

@interface EMOAllMicGroupView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * imgView;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * priceLab;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * numLab;

@end

@implementation EMOAllMicGroupView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.size = SIZE(50, 70);
        
        UIView *view = [[UIView alloc]init];
        view.frame = FRAME(0, 15, 50, 55);
        [self addSubview:view];
        [view az_backgroundWithVerticalColors:@[FCOLOR(@"#FFBB77"),FCOLOR(@"#FF7450")]];
        view.yy_radius = 6;

        _imgView = [[UIImageView alloc]init];
        _imgView.contentMode = 2;
        [self addSubview:_imgView];
        [_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(33, 30));
            make.top.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
        }];
        
        UIView *priceView = UIView.new;
        priceView.backgroundColor = FCOLOR(@"#FF895B");
        [self addSubview:priceView];
        priceView.yy_radius = 6;
        
        _priceLab = [UILabel labelWithText:@"0" font:PFSCMedium(8) textColor:@"#ffffff" textAlignment:0];
        [priceView addSubview:_priceLab];
        
        UIImageView *priceImg = [UIImageView.alloc initWithImage:IMAGE(@"EMO_ diamond_img_1")];
        [priceView addSubview:priceImg];
        
        [priceView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(12);
            make.top.mas_equalTo(31);
        }];
        
        [_priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.mas_equalTo(0);
            make.left.mas_equalTo(5);
        }];
        
        [priceImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-5);
            make.centerY.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(10, 10));
            make.left.mas_equalTo(_priceLab.mas_right).offset(3);
        }];
        
        _numLab = [UILabel labelWithText:@"送全麦进群\n(打赏9人)" font:PFSCMedium(8) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        _numLab.numberOfLines = 2;
        [self addSubview:_numLab];
        
        [_numLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.bottom.mas_equalTo(-3);
        }];
        
        [self addTarget:self action:@selector(clickAction)];
    }
    return self;
}

- (void)clickAction{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomActivity, @{});
    
}

- (void)setMicGroupDic:(NSDictionary *)micGroupDic{
    
    _micGroupDic = micGroupDic;
    
    [_imgView emo_AFImage:micGroupDic[@"icon"] placehoderImage:@" "];
    _priceLab.text = IntToString([micGroupDic[@"price"] integerValue]);
    
    NSInteger num = [micGroupDic[@"num"] integerValue];
    _numLab.text = FORMAT(@"送全麦进群\n(打赏%zd人)",num);
    
}

@end
