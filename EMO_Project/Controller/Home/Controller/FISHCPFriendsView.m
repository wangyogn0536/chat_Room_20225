//
//  FISHCPFriendsView.m
//  iOS_Project
//
//  Created by 张维 on 2021/8/9.
//

#import "FISHCPFriendsView.h"
#import "GXCardView.h"
#import "GXCardItemDemoCell.h"

@interface FISHCPFriendsView ()<GXCardViewDataSource, GXCardViewDelegate, UITableViewDelegate>

@property (nonatomic, strong) GXCardView *cardView;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * leftBtn;
/** <#statements#>  */
@property (nonatomic, strong) UIButton   * rightBtn;

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * imgView;
/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * avatarView;
/** title  */
@property (nonatomic, strong) UILabel   * titleLab;

/** 一共可滑  */
@property (nonatomic, assign) NSInteger    maxNum;
/** 滑过几条  */
@property (nonatomic, assign) NSInteger    huaNum;


@end

@implementation FISHCPFriendsView

- (GXCardView *)cardView{
    
    if (!_cardView) {
        _cardView = [[GXCardView alloc]initWithFrame:FRAME((KSCREEN_W-330)/2, kNavHeight + 74, 330, 415)];
    }
    return _cardView;
    
}

- (UIImageView *)imgView{
    if (!_imgView) {
        _imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_friend_10")];
        [self addSubview:_imgView];
        
        CABasicAnimation *rotationAnimation = [CABasicAnimation animationWithKeyPath:@"transform.rotation.z"];
        rotationAnimation.toValue = [NSNumber numberWithFloat:M_PI*2.0];
        rotationAnimation.duration = 1.8;
        rotationAnimation.repeatCount = HUGE_VALF;
        [_imgView.layer addAnimation:rotationAnimation forKey:@"rotationAnimation"];

    }
    return _imgView;
}

- (UIImageView *)avatarView{
    if (!_avatarView) {
        _avatarView = [[UIImageView alloc]init];
        _avatarView.contentMode = 2;
        _avatarView.yy_radius = 70;
        [self addSubview:_avatarView];
        [_avatarView emo_AFImage:USER.info.avatar placehoderImage:EMO_Defult_Avatar];
    }
    return _avatarView;
}

- (UILabel *)titleLab{
    if (!_titleLab) {
        _titleLab = [UILabel labelWithText:@"正在为你匹配对象..." font:PFSCBold(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        [self addSubview:_titleLab];
    }
    return _titleLab;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
//        [self az_backgroundWithHorizontalColors:@[FCOLOR(@"#9F63FB"),FCOLOR(@"#6D6AFF")]];
        UIImageView *bkimgView = [[UIImageView alloc]initWithImage:IMAGE(@"mycpbk")];
        [self addSubview:bkimgView];
        bkimgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        for (int i=0; i<2; i++) {
            UIButton *button = [UIButton buttonWithImage:i==0?@"fish_friend_2":@"fish_friend_7"];
            button.tag = i+1;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [self addSubview:button];
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.right.mas_equalTo(i==0?-20:-65);
                make.top.mas_equalTo(kStatusBarHeight);
                make.size.mas_equalTo(SIZE(45, 45));
            }];
            if (i==1) {
                button.hidden = YES;
            }
            
            UIButton *sender = [UIButton buttonWithImage:i==0? @"EMO_friend_3":@"EMO_friend_6"];
            sender.tag = i+10;
            [sender addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [self addSubview:sender];
            
            [sender mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerX.mas_equalTo(i==0?-70:70);
                make.bottom.mas_equalTo(-20);
                make.size.mas_equalTo(SIZE(60, 60));
            }];
            
            if (i==0) {
                _leftBtn = sender;
            }else{
                _rightBtn = sender;
            }
        }
        
        
        [self addSubview:self.cardView];
        
        
        self.cardView.dataSource = self;
        self.cardView.delegate = self;
        self.cardView.visibleCount = 2;
        self.cardView.lineSpacing = 0;
        self.cardView.interitemSpacing = 0;
        self.cardView.maxAngle = 15.0;
        self.cardView.maxRemoveDistance = 100.0;
        self.cardView.isRepeat = NO; // 新加入
        [self.cardView registerNib:[UINib nibWithNibName:NSStringFromClass([GXCardItemDemoCell class]) bundle:nil] forCellReuseIdentifier:@"GXCardViewCell"];
        
        [self.cardView reloadData];

//        [self.imgView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.mas_equalTo(kNavHeight + 32);
//            make.centerX.mas_equalTo(0);
//            make.size.mas_equalTo(SIZE(300, 300));
//        }];
//
//        [self.avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.size.mas_equalTo(SIZE(140, 140));
//            make.center.mas_equalTo(self.imgView);
//        }];
//
//        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.mas_equalTo(self.imgView.mas_bottom).offset(18);
//            make.centerX.mas_equalTo(0);
//        }];
        
//        [self switchCPView:YES];
    }
    return self;
}


- (void)switchCPView:(BOOL)isCP{
    
    if (isCP) {
        
        self.cardView.hidden = NO;
        _leftBtn.hidden = NO;
        _rightBtn.hidden = NO;
        
        _imgView.hidden = YES;
        _avatarView.hidden = YES;
        _titleLab.hidden = YES;
        
    }else{
        
        self.cardView.hidden = YES;
        _leftBtn.hidden = YES;
        _rightBtn.hidden = YES;
        
        _imgView.hidden = NO;
        _avatarView.hidden = NO;
        _titleLab.hidden = NO;
        
    }
    
}



#pragma mark - GXCardViewDataSource

- (GXCardViewCell *)cardView:(GXCardView *)cardView cellForRowAtIndex:(NSInteger)index {
    GXCardItemDemoCell *cell = [cardView dequeueReusableCellWithIdentifier:@"GXCardViewCell"];
    
//    cell.model = self.dataArr[index];
    
    return cell;
}

- (NSInteger)numberOfCountInCardView:(UITableView *)cardView {
    return 33;
}

#pragma mark - GXCardViewDelegate

- (void)cardView:(GXCardView *)cardView didRemoveLastCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index {
//    if (!cardView.isRepeat) {
//        [self requestCPList];
//    }
}

- (void)cardView:(GXCardView *)cardView didRemoveCell:(GXCardViewCell *)cell forRowAtIndex:(NSInteger)index direction:(GXCardCellSwipeDirection)direction {

    if (self.maxNum - self.huaNum <= 0) {
        self.cardView.maxRemoveDistance = KSCREEN_W;
        [self.cardView reloadData];
        
        HUD(@"今日匹配已达上限");
        return;
    }
    
    
  
}


- (void)buttonAction:(UIButton *)sender{
    if (sender.tag == 1) {
    
        
    }else if (sender.tag == 2){
        
        
    }else if (sender.tag == 10){
                
        if (self.maxNum - self.huaNum <= 0) {
            self.cardView.maxRemoveDistance = KSCREEN_W;
            [self.cardView reloadData];
            
            HUD(@"今日匹配已达上限");
            return;
        }
        
        [self.cardView removeTopCardViewFromSwipe:GXCardCellSwipeDirectionLeft];
        
    }else{
        
        if (self.maxNum - self.huaNum <= 0) {
            self.cardView.maxRemoveDistance = KSCREEN_W;
            [self.cardView reloadData];
            
            HUD(@"今日匹配已达上限");
            return;
        }
        
        [self.cardView removeTopCardViewFromSwipe:GXCardCellSwipeDirectionRight];
        
    }
}

@end
