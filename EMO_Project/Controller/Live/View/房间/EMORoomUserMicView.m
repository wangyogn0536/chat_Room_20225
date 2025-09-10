//
//  EMORoomUserMicView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMORoomUserMicView.h"

@interface EMORoomUserMicView ()<SVGAPlayerDelegate>

/** 声波  */
@property (nonatomic, strong) SVGAPlayer   * voiceView;
/** <#statements#>  */
@property (nonatomic, strong) SVGAParser   * parser;

/** 头像框  */
@property (nonatomic, strong) UIImageView   * pictureFrameView;

/** 头像  */
@property (nonatomic, strong) UIImageView   * avatarView;

/** 倒计时  */
@property (nonatomic, strong) UILabel   * timeLab;

/** 表情包 */
@property (nonatomic, strong) YYAnimatedImageView   * emojiView;

/** 麦克风状态  */
@property (nonatomic, strong) UIImageView   * microView;

/** <#statements#>  */
@property (nonatomic, strong) UIView   * nameView;
/** 名字标签  */
@property (nonatomic, strong) UIImageView   * nameLabelView;
/** 昵称  */
@property (nonatomic, strong) UILabel   * nickLab;
/** 魅力值  */
@property (nonatomic, strong) UILabel   * charmLab;
/** 魅力值 icon */
@property (nonatomic, strong) UIImageView   * charmImg;

/** 魅力值VIew  */
@property (nonatomic, strong) UIView   * charmView;

/** 麦克风类型  */
@property (nonatomic, assign) EMORoomMicType    type;

/** 魅力值  */
@property (nonatomic, assign) NSInteger    charm;

/** 倒计时  */
@property (nonatomic, strong) NSTimer   * timer;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    second;

/** gif 播放次数  */
@property (nonatomic, assign) NSInteger    playCount;

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isSvgAnimation;

/* <#name#> */
@property(nonatomic, strong) UIImageView   * imgView;
/** <#statements#>  */
@property (nonatomic, copy) NSDictionary   * resultDic;

/** 离开状态  */
@property (nonatomic, strong) UIImageView   * leaveView;


@property (nonatomic, assign) NSInteger    wheat;

@end

@implementation EMORoomUserMicView


- (instancetype)initWithAvatarWidth:(CGFloat)avatarW Spacing:(CGFloat)space wheat:(NSInteger)wheat
{
    self = [super init];
    if (self)
    {
        self.clipsToBounds=YES;
        self.isSvgAnimation=NO;
        self.wheat=wheat;
        
        [self addSubview:self.voiceView];
        
        [self addSubview:self.avatarView];

        
        [self.avatarView addSubview:self.timeLab];
        
        [self addSubview:self.pictureFrameView];
        
        [self addSubview:self.emojiView];


        [self addSubview:self.imgView];

        [self addSubview:self.microView];

//        [self addSubview:self.nameView];
//        [self.nameView addSubview:_nameLabelView];

        [self addSubview:self.nickLab];
        
        [self addSubview:self.charmView];
        
        [self.charmView addSubview:self.charmImg];
        
        [self.charmView addSubview:self.charmLab];
        
        [self.avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(avatarW, avatarW));
            make.top.mas_equalTo(space);
            make.centerX.mas_equalTo(0);
        }];
        self.avatarView.circle=YES;
        [self.timeLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.mas_equalTo(0);
        }];
        
        [self.emojiView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(avatarW, avatarW));
            make.center.mas_equalTo(self.avatarView);
        }];
        [self.imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.mas_equalTo(self.emojiView);
        }];

        [self.pictureFrameView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.avatarView.mas_top).offset(-space);
            make.left.mas_equalTo(self.avatarView.mas_left).offset(-space);
            make.right.mas_equalTo(self.avatarView.mas_right).offset(space);
            make.bottom.mas_equalTo(self.avatarView.mas_bottom).offset(space);
        }];

        [self.voiceView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.left.right.top.bottom.mas_equalTo(3);
            make.top.mas_equalTo(self.avatarView.mas_top).offset(-space*1.5);
            make.left.mas_equalTo(self.avatarView.mas_left).offset(-space*1.5);
            make.right.mas_equalTo(self.avatarView.mas_right).offset(space*1.5);
            make.bottom.mas_equalTo(self.avatarView.mas_bottom).offset(space*1.5);

        }];

        [self.microView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.avatarView.mas_right).offset(-2);
            make.bottom.mas_equalTo(self.avatarView.mas_bottom).offset(-2);
        }];


        [self.nickLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.avatarView.mas_bottom).offset(space-3);
            make.left.mas_equalTo(self.avatarView.mas_left).offset(-space);
            make.right.mas_equalTo(self.avatarView.mas_right).offset(space);
            make.height.mas_equalTo(16);
        }];
        [self.charmView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.nickLab.mas_bottom).offset(-1);
            make.centerX.mas_equalTo(self.avatarView.mas_centerX);
            make.height.mas_equalTo(13);
        }];
        self.charmView.circle=YES;

        [self.charmImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(5);
            make.size.mas_equalTo(SIZE(12, 12));
            make.centerY.mas_equalTo(0);
        }];

        [self.charmLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.charmImg.mas_right).offset(4);
            make.top.bottom.mas_equalTo(0);
            make.right.mas_equalTo(-6);
        }];

        RACSignal *signal = RACObserve(self.emojiView, currentAnimatedImageIndex);
        [signal skip:1];
        @weakify(self);
        [signal subscribeNext:^(id x) {
            @strongify(self);
            if ([x integerValue] == 0 && !self.emojiView.hidden) {
                self.playCount --;
                if (self.playCount <= 0) {
                    [self displayEmojiResult];
                }
            }
        }];
        [self addSubview:self.leaveView];

        [self.leaveView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.avatarView.mas_right).offset(-2);
            make.bottom.mas_equalTo(self.avatarView.mas_bottom).offset(-2);
        }];
    }
    return self;
}

- (NSString *)defultTitle{
    NSString * titleStr;
    if (self.isBoos)
    {
        titleStr=@"老板位";
    }else
    {
        if (self.isManager)
        {
            titleStr=@"主持位";
        }else
        {
            if (self.isDefault)
            {
                titleStr=FORMAT(@"%ld号麦位",(long)self.wheat-1);
            }else
            {
                titleStr=FORMAT(@"%ld号麦位",(long)self.wheat+1);
            }
        }
    }
    return titleStr;
}

- (void)displayEmojiResult {
    
    BOOL is_game = [self.resultDic[@"is_game"] boolValue];
    [self.emojiView stopAnimating];

    dispatch_async(dispatch_get_main_queue(), ^{
        self.emojiView.hidden = YES;
    });

    
    EMOAPPTool.shared.isGifAnimation = NO;
    
    if (is_game) {
     
//        WeakSelf
//        self.playCount = 1;
//        [self showResultEmojiCompletion:^{
//
//            weakSelf.playCount = 0;
//            weakSelf.imgView.hidden = YES;
//            weakSelf.imgView.image = IMAGE(@" ");
//
//        }];
        
        NSDictionary *dict = @{
            @"result":self.resultDic,
            @"model":self.userModel
        };
        
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatGameGif, dict);

    }
    
}

- (void)showResultEmojiCompletion:(void(^)(void))completion {
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.imgView.hidden = NO;

        [self.imgView emo_AFImage:self.resultDic[@"resultUrl"] placehoderImage:@" "];

    });
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        completion();
    });
}

- (void)timerBegin{
    if (!_timer) {
        _timer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(timerEvent) userInfo:nil repeats:YES];
        [[NSRunLoop currentRunLoop] addTimer:_timer forMode:NSRunLoopCommonModes];
    }
}

- (void)timerEvent{
    
    _second --;
    
    if (_second > 0)
    {
        
        dispatch_async(dispatch_get_main_queue(), ^{
            self.timeLab.hidden = NO;

        });
        
        NSString *str_minute = [NSString stringWithFormat:@"%ld",_second/60];
        if ([str_minute integerValue] < 10) {
            str_minute = FORMAT(@"0%@",str_minute);
        }
        
        //format of second
        NSString *str_second = [NSString stringWithFormat:@"%ld",_second%60];
        if ([str_second integerValue] < 10) {
            str_second = FORMAT(@"0%@",str_second);
        }
        
        //format of time
        NSString *format_time = [NSString stringWithFormat:@"%@:%@",str_minute,str_second];
        
        _timeLab.text = format_time;

//        _micModel.is_open_time = YES;
    }else{
        dispatch_async(dispatch_get_main_queue(), ^{
            self.timeLab.hidden = YES;

        });
        
        if (self.userModel) {
            
            EMOUserInfo *userInfo = self.userModel;
            _nickLab.text = userInfo.nickname.length > 5? FORMAT(@"%@...",[userInfo.nickname substringToIndex:5]) : userInfo.nickname;
            
        }else
        {
            _nickLab.text = [self defultTitle];
        }

        [self invalidateTimer];
        
    }
    
}


- (void)cancelSecondAction{
    
    _second = 0;
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.timeLab.hidden = YES;

    });
    
    [self invalidateTimer];
    
}


- (UIImage *)imageWithBoss:(BOOL)isBoss{
    if (isBoss) {
        return IMAGE(@"room_seat_boss");
    }
    return IMAGE(@"room_seat_empty");
}

- (NSString *)charmValue:(NSInteger)value{
    if (value > 10000) {
        return FORMAT(@"%.2fW",value/10000.0);
    }
    return IntToString(value);
}

- (void)bindMicData:(RCVoiceSeatInfo *)micModel UserDetail:(EMOUserInfo *)userInfo isBoos:(BOOL)isBoos
{
    self.seatInfo = micModel;
    if (userInfo)
    {
        self.userModel=userInfo;
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        self.isBoos = isBoos;
        EMOWheatList *micM =[EMOWheatList new];
        if (!KStringIsNull(micModel.extra)) {
            micM =[EMOWheatList mj_objectWithKeyValues:[micModel.extra mj_JSONData]];
        }

        self.micModel=micM;
        
//        self.is_wheat_fashen = micModel.mute;
        self.microView.hidden = !micModel.mute;
         
        self.charmView.hidden = !micM.is_charm_status;

        if (micM.is_open_time)
        {
            [self downSecondAction:micM.time/1000];
        }else
        {
            [self cancelSecondAction];
        }

//        if (self.wheat==0)
//        {
//            [self.leaveView setHidden:micModel.status==1?NO:YES];
//        }
        if (micM.wheat!=0)
        {
            if (micModel.status==RCSeatStatusEmpty) { // 没人
                self.avatarView.image = [self imageWithBoss:isBoos];

                self.nickLab.text = [self defultTitle];
                
                self.pictureFrameView.image = IMAGE(@" ");
                        
                [self cleanCharmAction];
            }else if (micModel.status==RCSeatStatusLocking)
            {
                self.avatarView.image = IMAGE(@"room_seat_lock");
                self.nickLab.text = [self defultTitle];
                
                self.pictureFrameView.image = IMAGE(@" ");
                        
                [self cleanCharmAction];
            }else{
                
                if (userInfo) {
                                
//                    EMOUserInfo *userInfo = micM.user_info;
                    
                    [self.avatarView emo_AFImage:userInfo.avatar placehoderImage:DEFAULT_USERHEAD];
                    [self.pictureFrameView sd_setImageWithURL:URL(userInfo.seat_url)];
                    self.nickLab.text = userInfo.nickname.length > 5? FORMAT(@"%@...",[userInfo.nickname substringToIndex:5]) : userInfo.nickname;
                    self.charmLab.text = [self charmValue:userInfo.charm];
                    self.charm = userInfo.charm;
            
                }else
                {
                    self.avatarView.image = [self imageWithBoss:isBoos];

                    self.nickLab.text = [self defultTitle];
                    
                    self.pictureFrameView.image = IMAGE(@" ");

                }
            }
        }
    });
}



- (void)bindRoomHostUserDetail:(EMOUserInfo *)userInfo{
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.microView.hidden = YES;
//        if (self.wheat==0)
//        {
//            [self.leaveView setHidden:YES];
//        }

//        self.leaveView.hidden = userInfo.state;
    });
    if (userInfo)
    {
        self.userModel=userInfo;
    }

    [_avatarView emo_AFImage:userInfo.avatar placehoderImage:DEFAULT_USERHEAD];
    [_pictureFrameView sd_setImageWithURL:URL(userInfo.seat_url)];
    _nickLab.text = userInfo.nickname.length > 5? FORMAT(@"%@...",[userInfo.nickname substringToIndex:5]) : userInfo.nickname;
    self.charmLab.text = [self charmValue:userInfo.charm];
    self.charm = userInfo.charm;
    
}


- (void)lockWheatAction:(BOOL)isLock{
    
    WS(weakSelf);
    if (isLock) {
        dispatch_async(dispatch_get_main_queue(), ^{
            weakSelf.avatarView.image = IMAGE(@"room_seat_lock");
        });

    }else{
        dispatch_async(dispatch_get_main_queue(), ^{
            weakSelf.avatarView.image =[weakSelf imageWithBoss:weakSelf.isBoos];
        });
    }
    
}

- (void)changeWheatCharm:(NSString *)value{
    if (self.userModel.charm < [value integerValue])
    {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.charmLab.text = value;
            self.charm = [value integerValue];
        });
    }
}

- (void)charmOneChange:(BOOL)isOpen{
    
    _micModel.is_charm_status = isOpen;
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.charmView.hidden = YES;
    });

    if (isOpen) {
        
        dispatch_async(dispatch_get_main_queue(), ^{
            self.charmView.hidden = NO;
        });
    }
    
    self.charmLab.text = @"0";
    self.charm = 0;
}

- (void)cleanCharmAction{
    
    self.charmLab.text = @"0";
    self.charm = 0;
    
}

- (void)invalidateTimer
{
    _second = 0;
    if (_timer) {
        [_timer invalidate];
        _timer = nil;
    }
    
    _micModel.is_open_time = NO;
}

- (void)downSecondAction:(NSInteger)second{
    
    NSInteger time = [[NSDate ac_getCurrentTimeStringToMilliSecond] integerValue];
    NSInteger value = second - time;
    if (value > 0) {
        _second = value;
        
        [self timerBegin];
    }else{
        [self invalidateTimer];
    }
    
}

- (void)mikeOpenOrCloseAction:(BOOL)isOpen{
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.microView.hidden = isOpen;
    });
    
}

- (void)avatarClick{
    
    self.micModel.user_info=self.userModel;
    self.seatInfo.extra=[self.micModel mj_JSONString];

    if (self.isHost) {

        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomLookHostDetail, @{@"micModel":self.seatInfo});
        return;
    }
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomMicAction, @{@"micModel":self.seatInfo});
}

- (void)mikeGifShowAction:(NSDictionary *)resultDic{
    
    if (!self.emojiView.animating && self.playCount != 1) {
        
        self.playCount = 1;
        
        self.resultDic = resultDic;
        
        [self.emojiView setImageWithURL:URL(resultDic[@"gifUrl"]) placeholder:nil];
        
        [self.emojiView startAnimating];
        
        dispatch_async(dispatch_get_main_queue(), ^{
            self.emojiView.hidden = NO;
        });
        
        EMOAPPTool.shared.isGifAnimation = YES;
    }
    
}


// 结束动画
- (void)svgaPlayer:(SVGAPlayer *)player didAnimatedToPercentage:(CGFloat)percentage{
    
    if (percentage == 1) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.isSvgAnimation = NO;
            self.voiceView.hidden = YES;
        });

    }

}

- (void)playSpeakShowSVGAAction{
    
    if (self.isSvgAnimation == NO)
    {
//        EMO_sound_waves
        [self.parser parseWithNamed:@"myyinbo" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    self.voiceView.videoItem = videoItem;
                    self.voiceView.hidden = NO;
                    self.isSvgAnimation = YES;
                    [self.voiceView startAnimation];

                });
            }
        } failureBlock:^(NSError * _Nonnull error) { }];
        
    }
    
}

- (void)updateMicMessage{
    
    EMOUserInfo *userInfo = self.userModel;
    
    [_avatarView emo_AFImage:userInfo.avatar placehoderImage:DEFAULT_USERHEAD];
    [_pictureFrameView sd_setImageWithURL:URL(userInfo.seat_url)];
    _nickLab.text = userInfo.nickname.length > 5? FORMAT(@"%@...",[userInfo.nickname substringToIndex:5]) : userInfo.nickname;
}


#pragma mark lazy
- (SVGAPlayer *)voiceView
{
    if (!_voiceView) {
        _voiceView = [[SVGAPlayer alloc]initWithFrame:FRAME(0, 0, 80, 80)];
        _voiceView.loops = 1;
        _voiceView.clearsAfterStop = true;
        _voiceView.fillMode=@"Forward";
        _voiceView.userInteractionEnabled = NO;
        _voiceView.contentMode = UIViewContentModeScaleAspectFill;
        _voiceView.delegate = self;
    }
    return _voiceView;
}
- (SVGAParser *)parser
{
    if (!_parser)
    {
        _parser = [[SVGAParser alloc]init];
    }
    return _parser;
}
- (UIImageView *)avatarView
{
    if (!_avatarView)
    {
        _avatarView = [[UIImageView alloc]init];
        _avatarView.userInteractionEnabled = YES;
        _avatarView.contentMode = 2;
        [_avatarView setImage:IMAGE(@"room_seat_empty")];
        [_avatarView addTarget:self action:@selector(avatarClick)];
    }
    return _avatarView;
}
- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab = [UILabel labelWithText:@"" font:PFSCBold(9) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        _timeLab.backgroundColor = RGBS(0x000000, 0.4);
        _timeLab.hidden = YES;
    }
    return _timeLab;
}
- (UIImageView *)pictureFrameView
{
    if (!_pictureFrameView)
    {
        _pictureFrameView = [UIImageView new];
        _pictureFrameView.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _pictureFrameView;
}
- (YYAnimatedImageView *)emojiView
{
    if (!_emojiView)
    {
        _emojiView = [[YYAnimatedImageView alloc]init];
    }
    return _emojiView;
}

- (UIImageView *)imgView
{
    if (!_imgView)
    {
        _imgView = [UIImageView new];
        _imgView.hidden = YES;
    }
    return _imgView;
}

- (UIImageView *)microView
{
    if (!_microView)
    {
        _microView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_room_img_15")];
    }
    return _microView;
}

- (UIView *)nameView
{
    if (!_nameView) {
        _nameView = [UIView new];
    }
    return _nameView;
}
- (UIImageView *)nameLabelView
{
    if (!_nameLabelView)
    {
        _nameLabelView = [[UIImageView alloc]initWithImage:IMAGE(FORMAT(@"EMO_room_wheat_%zd",self.wheat))];
    }
    return _nameLabelView;
}
- (UILabel *)nickLab
{
    if (!_nickLab)
    {
        _nickLab = [UILabel labelWithText:@"昵称四字..." font:PFSCRegular(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _nickLab;
}

- (UIView *)charmView
{
    if (!_charmView) {
        _charmView = [UIView new];
        _charmView.backgroundColor = RGBS(0x378EFF, 0.7);
    }
    return _charmView;
}
- (UIImageView *)charmImg
{
    if (!_charmImg)
    {
        _charmImg = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_room_img_13")];
    }
    return _charmImg;
}
- (UILabel *)charmLab
{
    if (!_charmLab)
    {
        _charmLab = [UILabel labelWithText:@"0" font:PFSCRegular(8) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _charmLab;
}

- (UIImageView *)leaveView
{
    if (!_leaveView)
    {
        _leaveView= [[UIImageView alloc]initWithImage:IMAGE(@"EMO_room_img_8")];
        _leaveView.hidden = YES;
    }
    return _leaveView;
}


@end
