//
//  EMORoomAnimationView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/8.
//

#import "EMORoomAnimationView.h"

@interface EMORoomAnimationView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * avatarView;
@property (nonatomic, strong) UIImageView   * leftView;
@property (nonatomic, strong) UIImageView   * bgView;
/** <#statements#>  */
@property (nonatomic, strong) UIButton   * toBtn;

@property (nonatomic, strong) SVGAPlayer   * player;

@end

@implementation EMORoomAnimationView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        
//
//        UIImageView *imgView = [UIImageView.alloc initWithImage:IMAGE(@"EMO_room_img_61")];
//        imgView.frame = FRAME(20, 3.5, 345, 35);
//        [view addSubview:imgView];
        
        self.player = [[SVGAPlayer alloc]init];
        self.player.userInteractionEnabled = NO;
        self.player.loops = 0;
        self.player.contentMode = UIViewContentModeScaleAspectFill;
        self.player.clearsAfterStop = NO;
        [self addSubview:self.player];
        
        [self.player mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.right.bottom.mas_equalTo(0);
        }];
                
        UIView *view = [[UIView alloc]init];
        view.frame = FRAME(0, 0, self.width, self.height);
        [self addSubview:view];

        _avatarView = [UIImageView.alloc initWithFrame:FRAME(9, 40, 38, 38)];
        _avatarView.contentMode = 2;
        _avatarView.yy_radius = 19;
        _avatarView.yy_borderWidth = 2;
        _avatarView.yy_borderColor = FCOLOR(@"#FFDC1D");
        _avatarView.backgroundColor = UIColor.whiteColor;
        [view addSubview:_avatarView];
        
//        UIImageView *leftImg = [UIImageView.alloc initWithImage:IMAGE(@"EMO_room_img_60")];
//        leftImg.frame = FRAME(5, self.height/2-21, 23, 42);
//        [view addSubview:leftImg];
//        _leftView = leftImg;
        
        self.movingView = [[EMOMovingLabelsView alloc]initWithFrame:FRAME(52, self.height/2-21, self.width - 130, 42)];
        [view addSubview:self.movingView];
       
        self.movingView.colWidth = self.width - 130;
        self.movingView.minSpace = 44;
        self.movingView.speed = .5;
        self.movingView.backgroundColor = UIColor.clearColor;
        
        self.movingView.block = ^(NSDictionary * info) {
            NSLog(@"idx:%@\ndata:%@",info[@"idx"],((NSAttributedString *)info[@"data"]).string);
        };
        
        UIButton *toBtn = [UIButton creatNormalButton:FCOLOR(@"#FF1B1B") contentAlig:0 font:PFSCMedium(10) title:@"去围观"];
        [toBtn setBackgroundImage:IMAGE(@"EMO_room_img_62") forState:0];
        [view addSubview:toBtn];
        
        
        [toBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-20);
            make.size.mas_equalTo(SIZE(55, 18));
            make.centerY.mas_equalTo(view);
        }];
        
        _toBtn = toBtn;
        
    }
    return self;
}


- (void)bindDataAction:(EMORoomChatModel *)model{
    
    _avatarView.hidden = NO;
    _leftView.hidden   = NO;
    
    NSMutableAttributedString * mAttribute = [[NSMutableAttributedString alloc] init];
    _toBtn.hidden = NO;
//    [mAttribute EMOAppendString:@"   " font:PFSCMedium(11) color:FCOLOR(@"#ffffff")];
    
    _avatarView.frame = FRAME(9, 19, 38, 38);
    self.movingView.frame = FRAME(52, 17, self.width - 130, 42);

    [_toBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-13);
        make.size.mas_equalTo(SIZE(55, 20));
        make.centerY.mas_equalTo(_avatarView);
    }];

    if (model.imType == FULL_SERVICE_LOTTERY_NOTICE) { // 抽奖
        
        WS(weakSelf);
        [[SVGAParser new] parseWithNamed:@"mychoujiang" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {
                weakSelf.player.videoItem = videoItem;
                [weakSelf.player startAnimation];
            }
        } failureBlock:^(NSError * _Nonnull error) { }];

        _toBtn.hidden = YES;
        _leftView.hidden   = YES;
        
        _avatarView.frame = FRAME(40, 6, 38, 38);
        self.movingView.frame = FRAME(80, 4, self.width - 130, 42);

        [_toBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-17);
            make.size.mas_equalTo(SIZE(55, 20));
            make.centerY.mas_equalTo(_avatarView);
        }];

        [_avatarView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];

        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.fromUserInfo.nickname) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"用 " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.content) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"抽到了 " font:PFSCMedium(11) color:UIColor.whiteColor];
        

        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.roomLotteryInfo.name) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:FORMAT(@"x%zd",model.roomLotteryInfo.number) font:PFSCMedium(11) color:UIColor.whiteColor];

    }else if (model.imType == FULL_SERVICE_RED_PAKG){ // 红包
        
        [_avatarView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];

        
        [mAttribute EMOAppendString:@" 红包来啦~ " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.fromUserInfo.nickname) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"在 " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.roomInfo.room_name) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];

//        NSString *string = FORMAT(@"发出%@红包，快去抢红包吧！",model.redpakgInfo.lock == 0? @"普通" : (model.redpakgInfo.lock == 1? @"密码":@"口令"));
//        [mAttribute EMOAppendString:string font:PFSCMedium(11) color:UIColor.whiteColor];
        
    }else if (model.imType == FULL_SERVICE_SMALL_GIFT){ // 礼物

        WS(weakSelf);
//
        [[SVGAParser new] parseWithNamed:@"mysongli" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {
                
                weakSelf.player.videoItem = videoItem;
                [weakSelf.player startAnimation];
            }
        } failureBlock:^(NSError * _Nonnull error) { }];

        [_avatarView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];
        
        [mAttribute EMOAppendString:@" 真壕气~ 在 " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.roomInfo.room_name) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"直播间 " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.fromUserInfo.nickname) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"老板赠送给 " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.toUserInfo.nickname) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];

        
        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.giftInfo.name) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:FORMAT(@"x%zd",model.giftInfo.num) font:PFSCMedium(11) color:UIColor.whiteColor];

    }else if (model.imType == FULL_SERVICE_ROTOR_NOTICE){
        WS(weakSelf);
        [[SVGAParser new] parseWithNamed:@"mychoujiang" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {
                
                weakSelf.player.videoItem = videoItem;
                [weakSelf.player startAnimation];
            }
        } failureBlock:^(NSError * _Nonnull error) { }];

        _toBtn.hidden = YES;
        
        self.movingView.frame = FRAME(52, 0, self.width - 80, 42);
        
        [_avatarView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];

        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.fromUserInfo.nickname) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"用 " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:@"大转盘 " font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"抽到了 " font:PFSCMedium(11) color:UIColor.whiteColor];
        

        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.lotteryInfo.name) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:FORMAT(@"x%zd",model.lotteryInfo.num) font:PFSCMedium(11) color:UIColor.whiteColor];
        
    }else if (model.imType == FULL_SERVICE_GASHAPON_NOTICE){
        WS(weakSelf);
        [[SVGAParser new] parseWithNamed:@"mychoujiang" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {
                
                weakSelf.player.videoItem = videoItem;
                [weakSelf.player startAnimation];
            }
        } failureBlock:^(NSError * _Nonnull error) { }];

        _toBtn.hidden = YES;
        
        self.movingView.frame = FRAME(52, 0, self.width - 80, 42);
        
        [_avatarView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];

        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.fromUserInfo.nickname) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"用 " font:PFSCMedium(11) color:UIColor.whiteColor];
        [mAttribute EMOAppendString:@"扭蛋机 " font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:@"抽到了 " font:PFSCMedium(11) color:UIColor.whiteColor];
        

        [mAttribute EMOAppendString:FORMAT(@"%@ ",model.lotteryInfo.name) font:PFSCMedium(11) color:FCOLOR(@"#FDFB44")];
        [mAttribute EMOAppendString:FORMAT(@"x%zd",model.lotteryInfo.num) font:PFSCMedium(11) color:UIColor.whiteColor];
        
    }
    
    
    [self.movingView pauseAnimation];
    self.movingView.dataArray = @[mAttribute].mutableCopy;

    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self.movingView startAnimation];
    });

}

@end
