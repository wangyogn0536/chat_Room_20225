//
//  EMOChatTalkView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOChatTalkView.h"

@interface EMOChatTalkView ()<RCCallSessionDelegate,RCCallReceiveDelegate>

@property(nonatomic,strong)UIView * bgView;

@property (nonatomic, strong) UIImageView   * imgView;

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel * userTitleLab;

@property(nonatomic,strong)UILabel * contentLab;


@property (nonatomic, strong) UIButton * muteBtn;

@property (nonatomic, strong) UIButton * endBtn;

@property (nonatomic, strong) UIButton * speakBtn;

@property (nonatomic, strong) RCCallSession * callSession;

@property (nonatomic, strong) AVAudioPlayer *audioPlayer;

@property (nonatomic, assign) BOOL isPlay;

@property (nonatomic, strong) EMOOrderModel *orderModel;


@property (nonatomic, strong) NSTimer   * timer;
@property (nonatomic, strong) UILabel * timeLab;
@property (nonatomic, assign) NSInteger    second;

@end

@implementation EMOChatTalkView
-(instancetype)initWithFrame:(CGRect)frame PlayAudio:(BOOL)play orderModel:(EMOOrderModel *)model
{
    if (self=[super initWithFrame:frame])
    {
        self.isPlay=play;
        self.orderModel=model;
        self.touchNoRespod=YES;

        self.backgroundColor = WhiteColor;
        [self setupSubViews];
        [self setupViewsLayout];
//        [self configDeault];
        if (play)
        {
            
            [self updateUIWithStatus:1];

            [self.userImgView emo_AFImage:self.orderModel.avatar placehoderImage:DEFAULT_USERHEAD];
            [self.imgView emo_AFImage:self.orderModel.avatar placehoderImage:DEFAULT_USERHEAD];
            self.userTitleLab.text=self.orderModel.nickname;
            [self callStart];

        }else
        {
            [self updateUIWithStatus:2];
            [self timerBegin];

        }
        [self EMOAddNotifiCationEvent];

        
    }
    return self;
}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{

    if (event == EMOActionEventMessageCancle)
    {
        [self endPalyAudio];
        [self closeView];
    }

}
- (void)updateUIWithStatus:(NSInteger)status
{
    switch (status) {
        case 1: {
            self.contentLab.hidden = NO;
            self.muteBtn.hidden = YES;
            self.speakBtn.hidden = YES;

            self.endBtn.hidden = NO;

            self.timeLab.hidden = YES;

        }
            break;
        case 2: {
            self.contentLab.hidden = YES;
            self.muteBtn.hidden = NO;
            self.speakBtn.hidden = NO;
            self.endBtn.hidden = NO;
            self.timeLab.hidden = NO;
        }
            break;
        default:
            break;
    }
}
- (void)setCurrentCallSection:(id)currentCallSection
{
    self.callSession=currentCallSection;
    
    RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:self.callSession.targetId];
    [self.userImgView emo_AFImage:userInfo.portraitUri placehoderImage:DEFAULT_USERHEAD];
    
    [self.imgView emo_AFImage:userInfo.portraitUri placehoderImage:DEFAULT_USERHEAD];
    self.userTitleLab.text=userInfo.name;
}
-(void)yuJianOperationAction:(UIButton *)sender
{
    if (sender.tag==1001)
    {
        sender.selected=!sender.selected;
        [self.callSession setMuted:sender.selected];
    }else if (sender.tag==1002){
        [self.callSession hangup];
    }else if (sender.tag==1003){
        sender.selected=!sender.selected;
        [self.callSession setSpeakerEnabled:sender.selected];
    }
}

#pragma mark RCCallSessionDelegate

/*!
 通话已接通

 @discussion
 通话已接通

 @remarks 代理
*/
- (void)callDidConnect
{
    NSLog(@"通话已接通");

    dispatch_async(dispatch_get_main_queue(), ^{
        [self.contentLab setHidden:YES];
        [self updateUIWithStatus:2];

    });
    
    [self endPalyAudio];
    [self timerBegin];
}

/*!
 通话已结束
 
 @discussion
 通话已结束
 
 @remarks 代理
*/
- (void)callDidDisconnect
{
    NSLog(@"通话已结束");
    [self closeView];
    
}


/*!
 对端用户正在振铃
 
 @param userId    正在振铃的用户ID
 @discussion
 对端用户正在振铃
 
 @remarks 代理
 */
- (void)remoteUserDidRing:(NSString *)userId
{
    NSLog(@"对端用户正在振铃%@",userId);
    [self playAudio];

}


/*!
 对端用户加入了通话
 
 @param userId    用户ID
 @param mediaType 用户的媒体类型
 @discussion
 对端用户加入了通话
 
 @remarks 代理
 */
- (void)remoteUserDidJoin:(NSString *)userId mediaType:(RCCallMediaType)mediaType
{
    NSLog(@"对端用户加入了通话%@",userId);
//    [self endPalyAudio];

}


/*!
 对端用户开启或关闭了麦克风的状态
 
 @param disabled  是否关闭麦克风
 @param userId    用户ID
 @discussion
 对端用户开启或关闭了麦克风的状态
 
 @remarks 代理
*/
- (void)remoteUserDidDisableMicrophone:(BOOL)disabled byUser:(NSString *)userId
{
    
}

/*!
 对端用户挂断

 @param userId 用户ID
 @param reason 挂断的原因
 @discussion
 对端用户挂断
 
 @remarks 代理
*/
- (void)remoteUserDidLeft:(NSString *)userId reason:(RCCallDisconnectReason)reason
{
    NSLog(@"对端用户挂断%@",userId);
    [self endPalyAudio];

}
/*!
 彩铃
 
 @discussion
 彩铃
 
 @remarks 代理
*/
- (void)shouldAlertForWaitingRemoteResponse
{
    NSLog(@"彩铃");

}

/*!
 来电铃声
 
 @discussion
 来电铃声
 
 @remarks 代理
*/
- (void)shouldRingForIncomingCall
{
    NSLog(@"来电铃声");

}

/*!
 通话接通或挂断时停止播放铃声
 
 @discussion
 通话接通或挂断时停止播放铃声
 
 @remarks 代理
 */
- (void)shouldStopAlertAndRing
{
    NSLog(@"通话接通或挂断时停止播放铃声");
    [self endPalyAudio];

}

/*!
 通话过程中的错误回调

 @param error 错误码
 @discussion
 通话过程中的错误回调
 
 @warning
 这个接口回调的错误码主要是为了提供必要的log以及提示用户，如果是不可恢复的错误，SDK会挂断电话并回调callDidDisconnect，App可以在callDidDisconnect中统一处理通话结束的逻辑
 
 @remarks 代理
 */
- (void)errorDidOccur:(RCCallErrorCode)error
{
    NSLog(@"通话过程中的错误回调%d",error);
}

/*!
 当前通话网络状态的回调，该回调方法每秒触发一次

 @param txQuality   上行网络质量
 @param rxQuality   下行网络质量, 接收到的所有远端用户网络质量的平均值
 @discussion
 当前通话网络状态的回调，该回调方法每秒触发一次
 
 @remarks 代理
 */
- (void)networkTxQuality:(RCCallQuality)txQuality rxQuality:(RCCallQuality)rxQuality
{
    NSLog(@"当前通话网络状态的回调，上行网络质量%d,下行网络质量%d",txQuality,rxQuality);

}


/*!
 当前通话某用户声音音量回调，该回调方法每两秒触发一次

 @param leavel   声音级别: 0~9, 0为无声, 依次变大
 @param userID   用户ID, 本端用户ID(发送音量) 或 远端用户ID(接收音量)
 @discussion
 当前通话某用户声音音量回调，该回调方法每两秒触发一次
 
 @remarks 代理
 */
- (void)audioLevel:(NSInteger)leavel userID:(NSString *)userID
{
    
}




#pragma mark UI

-(void)setupSubViews
{
    [self addSubview:self.bgView];
    [self.bgView addSubview:self.imgView];
    [self.bgView addSubview:self.userImgView];
    [self.bgView addSubview:self.userTitleLab];
    [self.bgView addSubview:self.contentLab];
    
    [self.bgView addSubview:self.muteBtn];
    [self.bgView addSubview:self.endBtn];
    [self.bgView addSubview:self.speakBtn];
    

    [self.bgView addSubview:self.timeLab];


}
-(void)setupViewsLayout
{
    self.bgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    self.imgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    self.userImgView.sd_layout
    .centerXEqualToView(self.bgView)
    .topSpaceToView(self.bgView, KSCREEN_H*.25)
    .widthIs(134)
    .heightIs(135);
    self.userImgView.circle=YES;

    self.userTitleLab.sd_layout
    .leftSpaceToView(self.bgView, 20)
    .rightSpaceToView(self.bgView, 20)
    .topSpaceToView(self.userImgView, 15)
    .heightIs(25);
    self.contentLab.sd_layout
    .leftSpaceToView(self.bgView, 20)
    .rightSpaceToView(self.bgView, 20)
    .topSpaceToView(self.userTitleLab, 10)
    .heightIs(20);

    
    self.endBtn.sd_layout
    .bottomSpaceToView(self.bgView, kSafeBottomSpace)
    .centerXEqualToView(self.bgView)
    .widthIs(70)
    .heightIs(100);

    self.muteBtn.sd_layout
    .rightSpaceToView(self.endBtn, 40)
    .centerYEqualToView(self.endBtn)
    .widthIs(70)
    .heightIs(100);
    self.speakBtn.sd_layout
    .leftSpaceToView(self.endBtn, 40)
    .centerYEqualToView(self.endBtn)
    .widthIs(70)
    .heightIs(100);

    self.timeLab.sd_layout
    .leftSpaceToView(self.bgView, 20)
    .rightSpaceToView(self.bgView, 20)
    .topSpaceToView(self.userTitleLab, 60)
    .heightIs(20);


}
-(void)configDeault
{
    [[RCCallClient sharedRCCallClient] setDelegate:self];

}
-(void)callStart
{

    RCMessagePushConfig * pushConfig =[RCMessagePushConfig new];
    pushConfig.pushTitle=@"您有一条来电";
    pushConfig.pushContent=@"来自遇见";

    BOOL isBoss =self.orderModel.play_user_id.integerValue==USER.info.user_id?NO:YES;

    EMOChatMessageModel * chatModel =[EMOChatMessageModel new];
    EMOUserInfo * fromUser =[EMOUserInfo new];
    fromUser.user_id=USER.info.user_id;
    fromUser.avatar=USER.info.avatar;
    fromUser.nickname=USER.info.nickname;
    
    EMOUserInfo * toUser =[EMOUserInfo new];
    toUser.user_id=isBoss?self.orderModel.play_user_id.integerValue:self.orderModel.user_id.integerValue;
    toUser.avatar=self.orderModel.avatar;
    toUser.nickname=self.orderModel.nickname;

    chatModel.fromUserInfo=fromUser;
    chatModel.toUserInfo=toUser;


    NSString * targetIdStr =isBoss?self.orderModel.play_user_id:self.orderModel.user_id;
    
    self.callSession=[[RCCallClient sharedRCCallClient] startCall:ConversationType_PRIVATE targetId:[EMOAPPTool chatUserID:targetIdStr.integerValue] to:@[[EMOAPPTool chatUserID:targetIdStr.integerValue]] mediaType:RCCallMediaAudio sessionDelegate:self extra:chatModel.mj_JSONString];
    [self playAudio];

    
}
-(void)playAudio
{
    if (![self.audioPlayer isPlaying]) {
        [self.audioPlayer play];
    }
}
-(void)endPalyAudio
{
    if ([self.audioPlayer isPlaying]) {
        [self.audioPlayer stop];
    }
}

- (void)closeView
{
    [self invalidateTimer];
    [UIView animateWithDuration:0.2 animations:^{
    } completion:^(BOOL finished) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.hidden = YES;
        });
    }];
}

- (void)startAnimation
{
    
    [UIView animateWithDuration:0.2 animations:^{
    } completion:^(BOOL finished) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.hidden = NO;
        });

    }];
}

- (void)timerBegin{
    [self invalidateTimer];
    self.second=0;
    if (!_timer) {
        _timer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(timerEvent) userInfo:nil repeats:YES];
        [[NSRunLoop currentRunLoop] addTimer:_timer forMode:NSRunLoopCommonModes];
    }
}
- (void)timerEvent{
    
    self.second ++;
    if (self.second > 0)
    {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.timeLab.hidden = NO;
            self.timeLab.text = [self getReadableStringForTime:self.second];
        });
    }

}
- (NSString *)getReadableStringForTime:(long)sec {
    if (sec < 60 * 60) {
        return [NSString stringWithFormat:@"%02ld:%02ld", sec / 60, sec % 60];
    } else {
        return [NSString stringWithFormat:@"%02ld:%02ld:%02ld", sec / 60 / 60, (sec / 60) % 60, sec % 60];
    }
}

- (void)invalidateTimer
{
    if (_timer) {
        [_timer invalidate];
        _timer = nil;
    }
}


#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=WhiteColor;
    }
    return _bgView;
}
- (UIImageView *)imgView{
    if (!_imgView) {
        _imgView = [[UIImageView alloc]initWithImage:IMAGE(@"")];
        _imgView.yy_radius = 0;
        _imgView.contentMode = 2;
        
        UIVisualEffectView *effectView = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:(UIBlurEffectStyleDark)]];
        [_imgView addSubview:effectView];
        
        [effectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.offset(0);
        }];
    }
    return _imgView;
}

- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        [_userImgView setImage:IMAGE(@"卡片-4")];
        _userImgView.contentMode=UIViewContentModeScaleAspectFit;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}
- (UILabel *)userTitleLab
{
    if (!_userTitleLab)
    {
        _userTitleLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _userTitleLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(16) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        _contentLab.text=@"正在呼叫";
    }
    return _contentLab;
}
- (UIButton *)muteBtn
{
    if (!_muteBtn)
    {
        _muteBtn = [UIButton buttonWithTitle:@"静音" titleColor:@"#FFFFFF" font:PFSCRegular(11)];
        [_muteBtn setImage:[UIImage imageNamed:@"yujian_mute"] forState:UIControlStateNormal];
        [_muteBtn setImage:[UIImage imageNamed:@"yujian_mute_s"] forState:UIControlStateSelected];
        [_muteBtn setImagePositionWithType:SSImagePositionTypeTop spacing:5];
        _muteBtn.tag=1001;
        [_muteBtn addTarget:self action:@selector(yuJianOperationAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _muteBtn;

}
- (UIButton *)endBtn
{
    if (!_endBtn)
    {
        _endBtn = [UIButton buttonWithTitle:@"挂断" titleColor:@"#FFFFFF" font:PFSCRegular(11)];
        [_endBtn setImage:[UIImage imageNamed:@"挂断"] forState:UIControlStateNormal];
        [_endBtn setImagePositionWithType:SSImagePositionTypeTop spacing:5];

        _endBtn.tag=1002;
        [_endBtn addTarget:self action:@selector(yuJianOperationAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _endBtn;

}

- (UIButton *)speakBtn
{
    if (!_speakBtn)
    {
        _speakBtn = [UIButton buttonWithTitle:@"扬声器" titleColor:@"#FFFFFF" font:PFSCRegular(11)];
        [_speakBtn setImage:[UIImage imageNamed:@"yujian_speak"] forState:UIControlStateNormal];

        [_speakBtn setImage:[UIImage imageNamed:@"yujian_speak_s"] forState:UIControlStateSelected];

        [_speakBtn setImagePositionWithType:SSImagePositionTypeTop spacing:5];
        _speakBtn.tag=1003;
        [_speakBtn addTarget:self action:@selector(yuJianOperationAction:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _speakBtn;

}
- (AVAudioPlayer *)audioPlayer
{
    if (!_audioPlayer) {
        NSString *path = [[NSBundle mainBundle]pathForResource:@"voip_call" ofType:@"mp3"];
        NSURL *url = [NSURL fileURLWithPath:path];
        _audioPlayer = [[AVAudioPlayer alloc]initWithContentsOfURL:url error:nil];
        // 设置播放属性
        _audioPlayer.numberOfLoops = -1; // 不循环
        [_audioPlayer prepareToPlay]; // 准备播放，加载音频文件到缓存
    }
    return _audioPlayer;
}


- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _timeLab.text=@"0:00";
    }
    return _timeLab;
}

@end
