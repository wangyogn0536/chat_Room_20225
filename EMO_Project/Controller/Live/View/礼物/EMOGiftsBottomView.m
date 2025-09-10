//
//  EMOGiftsBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOGiftsBottomView.h"
#import "EMOGiftsNumView.h"

@interface EMOGiftsBottomView ()<EMOBaseViewDelegate>

/** <#statements#>  */
@property (nonatomic, strong) EMOGiftsNumView   * numView;

@end

@implementation EMOGiftsBottomView

- (EMOGiftsNumView *)numView{
    if (!_numView) {
        _numView = [[EMOGiftsNumView alloc]init];
        _numView.hidden = YES;
        _numView.frame = FRAME(0, 0, KSCREEN_W, KSCREEN_H);
        _numView.delegate = self;
    }
    return _numView;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        UIImageView *goldImg = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_ diamond_img_1")];
        [self addSubview:goldImg];
        
        _totlaPriceLab = [UILabel labelWithText:@"0" font:PFSCMedium(13) textColor:@"#ffffff" textAlignment:0];
        [self addSubview:_totlaPriceLab];
        
        UIButton *topUpBtn = [UIButton creatNormalButton:FCOLOR(@"#8A94FF") contentAlig:0 font:PFSCMedium(16) title:@"充值"];
        [topUpBtn setImage:IMAGE(@"EMO_next_top_up") forState:0];
        [topUpBtn addTarget:self action:@selector(topUpAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:topUpBtn];
//        topUpBtn.hidden = YES;
        
        [goldImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.size.mas_equalTo(SIZE(17, 17));
            make.centerY.mas_equalTo(0);
        }];
        
        [_totlaPriceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(goldImg.mas_right).offset(4);
            make.centerY.mas_equalTo(0);
        }];
        
        [topUpBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(65, 44));
            make.left.mas_equalTo(_totlaPriceLab.mas_right);
            make.centerY.mas_equalTo(0);
        }];
        [topUpBtn layoutButtonWithEdgeInsetsStyle:MKButtonEdgeInsetsStyleRight imageTitleSpace:4];
        
        UIView *view = [UIView new];
        view.yy_radius = 15;
        view.yy_borderColor = FCOLOR(@"#8A94FF");
        view.yy_borderWidth = 1;
        [self addSubview:view];
        
        _numLab = [UILabel labelWithText:@"1" font:PFSCMedium(16) textColor:@"#8A94FF" textAlignment:NSTextAlignmentCenter];
        [view addSubview:_numLab];
        
        UIImageView *chooseImg = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_choose_btn_img")];
        [view addSubview:chooseImg];
        
        UIButton *songBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCMedium(16) title:@"赠送"];
        songBtn.backgroundColor = FCOLOR(@"#8A94FF");
        [songBtn addTarget:self action:@selector(songAction) forControlEvents:UIControlEventTouchUpInside];
        [view addSubview:songBtn];
        
        _songBtn = songBtn;
        
        [_numLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
//            make.width.mas_equalTo(40);
            make.top.bottom.mas_equalTo(0);
        }];
        
        [songBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.right.bottom.mas_equalTo(0);
            make.width.mas_equalTo(42);
        }];
        
        [chooseImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_numLab.mas_right).offset(12);
            make.size.mas_equalTo(SIZE(10, 6));
            make.centerY.mas_equalTo(0);
            make.right.mas_equalTo(songBtn.mas_left).offset(-5);
        }];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-15);
            make.height.mas_equalTo(30);
            make.centerY.mas_equalTo(0);
        }];

        UIButton *chooseView = [UIButton buttonWithType:UIButtonTypeSystem];
        [chooseView addTarget:self action:@selector(chooseNumberAction) forControlEvents:UIControlEventTouchUpInside];
        [view addSubview:chooseView];
        
        [chooseView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.bottom.mas_equalTo(0);
            make.right.mas_equalTo(songBtn.mas_left);
        }];
        
        
    }
    return self;
}


- (void)chooseNumberAction{
    [EMOCommenMethods.currentVC.view addSubview:self.numView];
    self.numView.hidden = NO;
}

- (void)_viewSelect:(id)view index:(NSInteger)index{
    
    NSString *numStr = view;
    
    self.numLab.text = numStr;
    
}


// 充值
- (void)topUpAction{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomTopUp, @{});
    EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventChatTopUp, @{});

}

- (void)songAction{
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
                
        [self.delegate _viewSelect:self.numLab.text index:0];
        
    }
    
}

@end
