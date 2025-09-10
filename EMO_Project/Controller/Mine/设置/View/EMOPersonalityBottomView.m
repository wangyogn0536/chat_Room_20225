//
//  EMOPersonalityBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOPersonalityBottomView.h"

@interface EMOPersonalityBottomView ()

/* view **/
@property (nonatomic, strong) UIView   * view;
/* <#statements#> **/
@property (nonatomic, strong) UILabel   * numLab;

/** <#statements#>  */
@property (nonatomic, strong) UILabel   * titleLab;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * buyBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMODecorateModel   * model;

@end

@implementation EMOPersonalityBottomView

- (instancetype)initType:(EMOMainpersonalityType)type
{
    self = [super init];
    if (self) {
        
        _view = [UIView new];
        _view.yy_radius = 15;
        _view.yy_borderWidth = 1;
        _view.yy_borderColor = FCOLOR(@"#8886FF");
        [self addSubview:_view];
        
        _numLab = [UILabel labelWithText:@"0/0天" font:PFSCMedium(16) textColor:@"#8886FF" textAlignment:NSTextAlignmentCenter];
        [_view addSubview:_numLab];
        
        UIButton *giftBtn = [UIButton buttonWithImage:@"EMO_mine_26"];
        [giftBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        giftBtn.tag = 1;
        giftBtn.backgroundColor = FCOLOR(@"#F7F7F7");
        [self addSubview:giftBtn];
        
        giftBtn.hidden = YES;
        
        UIButton *buyBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(16) title:@"购买"];;
        buyBtn.backgroundColor = FCOLOR(@"#8886FF");
        buyBtn.tag = 2;
        [buyBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:buyBtn];
        _buyBtn = buyBtn;
        
        UILabel *titleLab = [UILabel labelWithText:@"" font:PFSCBold(14) textColor:@"#8886FF" textAlignment:0];
        [self addSubview:titleLab];
        _titleLab = titleLab;
        titleLab.hidden = YES;
        
        [_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(12);
            make.left.mas_equalTo(20);
            make.height.mas_equalTo(30);
        }];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_view);
            make.centerY.mas_equalTo(_view);
        }];
        
        [_numLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(11);
            make.right.mas_equalTo(-11);
            make.centerY.mas_equalTo(0);
        }];
        
        
        [buyBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.right.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(88, 55));
        }];
        
        [giftBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.right.mas_equalTo(buyBtn.mas_left).offset(0);
            make.size.mas_equalTo(SIZE(88, 55));
        }];
    
        self.backgroundColor = UIColor.whiteColor;
        self.layer.shadowOffset = CGSizeMake(0,0);//阴影偏移量。有值是向下向右偏移
        self.layer.shadowOpacity = 0.4; //阴影透明度
        self.layer.shadowColor = FCOLOR(@"#B2B2B2").CGColor; //阴影颜色
        
        _view.hidden = YES;
    }
    
    return self;
}

- (void)buttonAction:(UIButton *)sender{
    
    if (sender.tag == 1) {
        
    }else if (sender.tag == 2){
        
        if (_model) {
            [self buyAction];

        }
    }
    

    
}

- (void)buyAction{
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
        [self.delegate _viewSelect:self index:0];
    }

    //修改title
//    NSString *detailStr = FORMAT(@"您将购买[%@]有效期%zd天，是否继续？",_model.name,_model.time);
//    [EMOCommenMethods showAlertTitle:@"购买提示" message:detailStr cancelButtonTitle:@"取消" sureButtonTitle:@"确认购买" cancelBlock:^{} sureBlock:^{
//        [EMONetWork emo_post:api_decorate_buy param:@{@"dress_id":@(weakSelf.model.dress_id),@"time":@(weakSelf.model.time),@"num":@(1)} succ:^(EMOResponse * _Nonnull response) {
//            HUD(@"操作成功");
//        }];
//    }];
    
}




- (void)setChooseAction:(EMODecorateModel *)model{
    _model = model;

    if (!_isMyBox) {
        _view.hidden = NO;
//        _numLab.text = FORMAT(@"%zd/%zd天",model.price,model.time);
    }else{
        
        _titleLab.text = FORMAT(@"剩余可穿戴时长：%@",model.end_time);
        
        if (model.is_use) {
            _buyBtn.backgroundColor = FCOLOR(@"#D5D4FF");
            [_buyBtn setTitle:@"取消穿戴" forState:0];
        }else{
            _buyBtn.backgroundColor = FCOLOR(@"#8886FF");
            [_buyBtn setTitle:@"穿戴" forState:0];
        }
    }

    
}

- (void)setIsMyBox:(BOOL)isMyBox{
    
    _isMyBox = isMyBox;
    
    if (isMyBox) {
        _titleLab.hidden = NO;
        _view.hidden = YES;
    }
    
}

@end
