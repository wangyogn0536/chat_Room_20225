//
//  EMORoomBottomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMORoomBottomView.h"

@interface EMORoomBottomView ()

/** 喇叭  */
@property (nonatomic, strong) UIButton   * hornBtn;
/** 麦克风  */
@property (nonatomic, strong) UIButton   * microBtn;

@property (nonatomic, strong) UIButton   * messView;

@property (nonatomic, strong) UIButton   * moreBtn;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * chatBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfo   * userInfo;

@end

@implementation EMORoomBottomView


- (instancetype)init
{
    self = [super init];
    if (self) {
                
        _hornBtn = [UIButton buttonWithImage:@"room_voice"];
        [_hornBtn setImage:IMAGE(@"room_voice_s") forState:UIControlStateSelected];
        [_hornBtn addTarget:self action:@selector(hornAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_hornBtn];
        
        
        _microBtn = [UIButton buttonWithImage:@"room_mic_s"];
        [_microBtn setImage:IMAGE(@"room_mic") forState:UIControlStateSelected];
        [_microBtn addTarget:self action:@selector(microphoneAction:) forControlEvents:UIControlEventTouchUpInside];
        _microBtn.hidden = YES;
        _microBtn.selected = NO;
        [self addSubview:_microBtn];
        
        
        _messView = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:UIControlContentHorizontalAlignmentLeft font:PFSCRegular(12) title:@"  说点什么..."];
        _messView.backgroundColor = RGBS(0xffffff, 0.2);
        _messView.yy_radius = 16;
        _messView.tag = 100;
        [_messView addTarget:self action:@selector(messaAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_messView];
                
        UIButton *expressionBtn = [UIButton buttonWithImage:@"EMO_room_btn_8"];
        expressionBtn.tag = 101;
        [expressionBtn addTarget:self action:@selector(messaAction:) forControlEvents:UIControlEventTouchUpInside];
        [_messView addSubview:expressionBtn];
        
        UIButton *chatBtn = [UIButton buttonWithImage:@"room_message"];
        [chatBtn setImage:IMAGE(@"room_message_s") forState:UIControlStateSelected];
        chatBtn.tag = 200;
        [chatBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:chatBtn];
        _chatBtn = chatBtn;
        
        UIButton *moreBtn = [UIButton buttonWithImage:@"EMO_room_btn_7_2"];
        [moreBtn setImage:IMAGE(@"EMO_room_btn_7_1") forState:UIControlStateSelected];
        moreBtn.tag = 201;
        [moreBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:moreBtn];
        moreBtn.selected=![EMOAPPTool giftShow];

        _moreBtn = moreBtn;
        

        UIButton *giftBtn = [UIButton buttonWithImage:@"room_gift"];
        giftBtn.tag = 202;
        [giftBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:giftBtn];
        _giftBtn = giftBtn;
        
//        [_voiceView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.size.mas_equalTo(SIZE(34, 34));
//            make.left.mas_equalTo(15);
//            make.bottom.mas_equalTo(0);
//        }];
        
//        2 5
        
        [_messView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.bottom.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(106, 32));
        }];
        
        [expressionBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-10);
            make.centerY.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(20, 32));
        }];

        
        [_hornBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_messView.mas_right).offset(10);
            make.size.mas_equalTo(SIZE(32, 32));
            make.centerY.mas_equalTo(_messView);
        }];
        
        [_microBtn mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.left.mas_equalTo(2);
            make.left.mas_equalTo(_hornBtn.mas_right).offset(10);
            make.size.mas_equalTo(SIZE(32, 32));
            make.centerY.mas_equalTo(_messView);
            
        }];

        
        [giftBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-15);
            make.centerY.mas_equalTo(_messView);
            make.size.mas_equalTo(SIZE(32, 32));
        }];
        
        
        [chatBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(giftBtn.mas_left).offset(-10);
            make.centerY.mas_equalTo(_messView);
            make.size.mas_equalTo(SIZE(32, 32));
        }];
        
        [moreBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(chatBtn.mas_left).offset(-10);
            make.bottom.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(32, 32));
        }];

        
    }
    return self;
}
-(void)openLocalAudio
{
    dispatch_async(dispatch_get_main_queue(), ^{
        self.microBtn.hidden = NO;
    });
    [EMOLiveManager.shared enableLocalAudio:NO];

}
// 用户上下麦
- (void)userOnWheatOrDownMic:(BOOL)isUp{
    
    if (isUp) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.microBtn.hidden = NO;

        });
        if (self.seatInfo&&self.seatInfo.mute)
        {
            self.microBtn.selected = NO;
        }
        [EMOLiveManager.shared enableLocalAudio:!self.microBtn.selected];

    }else{
        [EMOLiveManager.shared enableLocalAudio:YES];

        dispatch_async(dispatch_get_main_queue(), ^{
            self.microBtn.hidden = YES;

        });

        
    }
    
}



// 喇叭
- (void)hornAction:(UIButton *)sender{
    sender.selected = !sender.selected;
    [EMOLiveManager.shared managerMuteAllRemoteStreams:sender.selected];

}

// 麦克风
- (void)microphoneAction:(UIButton *)sender{
    

    if (sender.selected) {
        
        [EMOLiveManager.shared enableLocalAudio:YES];

    }else{
        
        if (self.seatInfo&& self.seatInfo.mute) {
            HUD(@"麦位已被禁言");
            return;
        }
        [EMOLiveManager.shared enableLocalAudio:NO];
    }
        
    sender.selected = !sender.selected;

}


// 消息
- (void)messaAction:(UIButton *)sender{
    if (sender.tag == 100) {
//        EMOActionEventRoomChatText
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatText, @{});
        
    }else{
        
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatEmoji, @{});
    }
}

- (void)buttonAction:(UIButton *)sender{
    
    if (sender.tag == 200) { // 聊天
        
        sender.selected=NO;
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChatList, @{});

    }else if (sender.tag == 202){ // 礼物按钮

        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomGifts, @{});

    }else if (sender.tag == 201){ // 效果按钮
        
        sender.selected = !sender.selected;

        [EMOAPPTool setGiftEffectShow:!sender.selected];
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomGiftShow, @{});

    }
    
}

- (void)bindBootom:(EMOUserInfo *)hostInfo user:(EMOUserInfo *)userInfo{
    
    _userInfo = userInfo;

}
- (void)userUpDownWheat:(RCVoiceSeatInfo *)wheatModel SeatStatus:(BOOL)isUp
{
    self.seatInfo = wheatModel;
    
    if (!isUp) { // 下麦
        
        [self userOnWheatOrDownMic:NO];
        
    }else{
        
        [self userOnWheatOrDownMic:YES];
        
    }
}

- (void)changeRoomChangeVolume:(NSInteger)index{
    if (index == 1) {
        [EMOLiveManager.shared managerMuteAllRemoteStreams:NO];
       CGFloat value1 = [EMOAPPTool musicVolume];

        [[RCRTCAudioMixer sharedInstance] setMixingVolume:value1];
        [[RCRTCAudioMixer sharedInstance] setPlayingVolume:value1];
        
        self.hornBtn.selected = NO;
        
    }else{
        
//        if (!self.micModel.is_wheat_fashen && self.userInfo.manager != 2) {
//            [EMOAgoraRtcManager.shared adjustSignalRecordVolume:NO];
//
//            return;
//        }
//        
        NSNumber * peopleVolume = [USERDEFAULTS objectForKey:EMO_People_Voice];
        [RCRTCEngine sharedInstance].defaultAudioStream.recordingVolume=peopleVolume.integerValue;

//        [EMOAgoraRtcManager.shared adjustSignalRecordVolume:[peopleVolume integerValue]];
        
        self.microBtn.selected = YES;
    }
}

@end
