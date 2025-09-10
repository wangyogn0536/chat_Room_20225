//
//  EMOBaseGiftView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOBaseGiftView.h"
#import "EMOGiftUsersView.h"
#import "EMOGiftsView.h"
#import "EMOGiftsBottomView.h"
#import "EMOMangHeAlertView.h"

@interface EMOBaseGiftView ()<EMOBaseViewDelegate>

/** user view  */
@property (nonatomic, strong) EMOGiftUsersView   * userView;
/** 礼物视图  */
@property (nonatomic, strong) EMOGiftsView   * giftsView;
/** <#statements#>  */
@property (nonatomic, strong) EMOGiftsBottomView   * bottomView;
/** <#statements#>  */
@property (nonatomic, strong) EMOMangHeAlertView   * mangheView;


/** 选中礼物  */
@property (nonatomic, strong) EMOGiftModel   * model;

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfo   * hostInfo;

/** <#statements#>  */
@property (nonatomic, strong) UIView   * totlaView;
@property (nonatomic, strong) UILabel   * totlaLab;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * mangHeBtn;


@end

@implementation EMOBaseGiftView

- (EMOGiftUsersView *)userView{
    if (!_userView) {
        _userView = [[EMOGiftUsersView alloc]initUser:self.hostInfo];
        [self.mainView addSubview:_userView];
    }
    return _userView;
}

- (EMOGiftsView *)giftsView{
    if (!_giftsView) {
        _giftsView = [[EMOGiftsView alloc]init];
    }
    return _giftsView;
}

- (EMOGiftsBottomView *)bottomView{
    if (!_bottomView) {
        _bottomView = [[EMOGiftsBottomView alloc]init];
        _bottomView.backgroundColor = UIColor.clearColor;
        _bottomView.delegate = self;
    }
    return _bottomView;
}

- (EMOMangHeAlertView *)mangheView{
    if (!_mangheView) {
        _mangheView = [[EMOMangHeAlertView alloc]initWithFrame:FRAME((KSCREEN_W-320)/2, (KSCREEN_H-468)/2, 320, 468)];
    }
    return _mangheView;
}


- (UIView *)totlaView{
    if (!_totlaView) {
        _totlaView = UIView.new;
        _totlaView.backgroundColor = RGBS(0x000000, 0.8);
        _totlaView.yy_radius = 10;
        _totlaView.hidden = YES;
        [self.mainView addSubview:_totlaView];
        
        _totlaLab = [UILabel labelWithText:@"背包总价值：0币" font:PFSCBold(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        [_totlaView addSubview:_totlaLab];
        
        [_totlaLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.mas_equalTo(0);
            make.left.mas_equalTo(10);
            make.right.mas_equalTo(-10);
        }];
        
    }
    return _totlaView;
}

- (UIButton *)mangHeBtn{
    if (!_mangHeBtn) {
        UIButton *mangHeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [mangHeBtn setImage:IMAGE(@"EMO_room_img_91") forState:0];
        [mangHeBtn addTarget:self action:@selector(mangHeClickAction) forControlEvents:UIControlEventTouchUpInside];
        mangHeBtn.hidden = YES;
        [self.mainView addSubview:mangHeBtn];
        _mangHeBtn = mangHeBtn;
    }
    return _mangHeBtn;
}


- (instancetype)initWithFrame:(CGRect)frame user:(EMOUserInfo *)hostUser
{
    self = [super initWithFrame:frame];
    if (self) {
        
        _hostInfo = hostUser;
        
        self.backgroundColor = RGBS(0xffffff, 0.01);
        self.mainView.backgroundColor = RGBS(0xffffff, 0.01);

        UIView *view = [[UIView alloc]initWithFrame:FRAME(0, 101, KSCREEN_W, 330+kTabBottomHeight)];
        view.backgroundColor = RGBS(0x000000, 0.8);
        [self.mainView addSubview:view];
        [view cornerRadius:EMOCornerRadiusTop radius:10];
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(446 + kTabBottomHeight);
            make.height.mas_equalTo(431 + kTabBottomHeight);
        }];
                
        [self.userView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(8);
            make.right.mas_equalTo(-8);
            make.top.mas_equalTo(40);
            make.height.mas_equalTo(56);
        }];
        
        [view addSubview:self.giftsView];
        [self.giftsView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(4);
            make.left.right.mas_equalTo(0);
            make.height.mas_equalTo(290);
        }];
        
        [view addSubview:self.bottomView];
        [self.bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.bottom.mas_equalTo(-kTabBottomHeight);
            make.height.mas_equalTo(55);
        }];
        
        [self.totlaView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-8);
            make.top.mas_equalTo(15);
            make.height.mas_equalTo(20);
        }];
        
        [self.mangHeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(8);
            make.top.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(270, 37));
        }];
        self.mangHeBtn.hidden = YES;

        WeakSelf
        self.giftsView.changeItemBlock = ^(EMORoomGiftType giftType) {
            if (giftType == EMORoomGiftBox) {
                weakSelf.totlaView.hidden = NO;
            }else{
                weakSelf.totlaView.hidden = YES;
            }
            
//            if (giftType == EMORoomGiftDefault) {
//                weakSelf.mangHeBtn.hidden = NO;
//            }else{
//                weakSelf.mangHeBtn.hidden = YES;
//            }
        };
        self.giftsView.boxTotlaPriceBlock = ^(NSInteger price) {
            weakSelf.totlaLab.text = FORMAT(@"背包总价值：%zd币",price);
        };
        
        self.giftsView.chooseBoxGiftBlock = ^(EMOGiftModel * _Nonnull selectModel) {
            
            weakSelf.model = selectModel;
            
        };
        
        self.giftsView.allGiftSendBlock = ^{
            
            if (weakSelf.userView.selectArr.count > 1) {
                HUD(@"只能全部送给一个用户");
                return;
            }
            
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"确定要将背包礼物全部送出吗？" cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
                
                [weakSelf sendGiftAction:weakSelf.model.number model:weakSelf.model];

            }];
            
            
        };
        
        self.giftsView.cleanGiftSendBlock = ^(NSMutableArray * _Nonnull boxArr, NSInteger totlaPrice) {
                        
            if (weakSelf.userView.selectArr.count == 0) {
                HUD(@"请选择一个送礼对象");
                return;
            }
            
            if (weakSelf.userView.selectArr.count > 1) {
                HUD(@"全部送出只能指定一名用户送出");
                return;
            }
            
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"确定要将背包礼物全部送出吗？" cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
                
                [weakSelf sendCleanGiftAction:boxArr totla:totlaPrice];

            }];
            
        };
        
        
        [self layoutIfNeeded];
    }
    return self;
}

- (void)_viewSelect:(id)view index:(NSInteger)index{
    
    NSInteger num = [view integerValue]; // 礼物数量
    self.model = self.giftsView.selectModel; // 礼物对象
    
    [self sendGiftAction:num model:self.model];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self getWalletRequest];
    });
    
}

- (void)sendGiftAction:(NSInteger)num model:(EMOGiftModel *)model{
    
    NSMutableArray *users = self.userView.selectArr; // 被赠送的对象
    
    EMORoomGiftType giftType = self.giftsView.giftType;
    
    if (self.model) {
        
        self.bottomView.songBtn.userInteractionEnabled = NO;
        
        // 在这里执行发送礼物的请求  完成之后回调
        WeakSelf
        if (self.giftDelegate && [self.giftDelegate respondsToSelector:@selector(_viewSelect:view:num:users:giftType:success:)]) {
            
            [self.giftDelegate _viewSelect:model view:self.bottomView.songBtn num:num users:users giftType:giftType success:^(BOOL isSucc) {
                
                [weakSelf.giftsView refreshBoxGifts:^(NSInteger index) {
                    
                    weakSelf.bottomView.songBtn.userInteractionEnabled = YES ;
                    
                }];
                
            }];
        }
        
    }else{
        
        HUD(@"请选择礼物");
        
    }
}

- (void)sendCleanGiftAction:(NSMutableArray *)boxArr totla:(NSInteger)totlaPrice{
    
    NSMutableArray *users = self.userView.selectArr; // 被赠送的对象
    
    EMORoomGiftType giftType = self.giftsView.giftType;
        
    self.bottomView.songBtn.userInteractionEnabled = NO;
    
    // 在这里执行发送礼物的请求  完成之后回调
    WeakSelf
    if (self.giftDelegate && [self.giftDelegate respondsToSelector:@selector(_viewSelect:view:users:totlaPrice:giftType:success:)]) {
        
        [self.giftDelegate _viewSelect:boxArr view:self.bottomView.songBtn users:users totlaPrice:totlaPrice giftType:giftType success:^(BOOL isSucc) {
                        
            [weakSelf.giftsView refreshBoxGifts:^(NSInteger index) {
                
                weakSelf.bottomView.songBtn.userInteractionEnabled = YES ;
                
            }];
            
        }];
    }
        

}


- (void)startAnimation{
    [super startAnimation];
    
    self.userView.wheatUserArray = self.wheatUserArray;

    self.userView.userModel = self.userModel;
    
    [self.userView refreshWheatUsersAction];
    
    [self.giftsView refreshBoxGifts:^(NSInteger index) {
        
    }];
    
    [self getWalletRequest];
    
}

- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            weakSelf.bottomView.totlaPriceLab.text = IntToString([response.data[@"coin"] integerValue]);
        }
        
    }];
    
}

- (void)mangHeClickAction{
    
    [self.mangheView showInView:EMOCommenMethods.currentVC.view];
    
}

@end
