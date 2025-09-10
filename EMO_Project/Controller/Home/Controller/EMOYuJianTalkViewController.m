//
//  EMOYuJianTalkViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/29.
//

#import "EMOYuJianTalkViewController.h"

#import "EMOYuJianTopView.h"

#import "EMOYuJianUserView.h"
#import <AVFoundation/AVFoundation.h>

#import "EMOYuJianCommentView.h"

#import "EMOYuJianTipView.h"

#import "EMOYuJianTalkFinishViewController.h"


@interface EMOYuJianTalkViewController ()<RCCallSessionDelegate,RCCallReceiveDelegate>

@property (nonatomic, strong) EMOYuJianTopView   * topView;

@property (nonatomic, strong) EMOYuJianTipView   * tipView;

@property (nonatomic, strong) AVAudioPlayer *audioPlayer;

@property (nonatomic, strong) UIImageView   * bgImageView;
@property (nonatomic, strong) UIImageView   * xinImageView;

@property (nonatomic, strong) UIButton * backBtn;

@property (nonatomic, strong) UIImageView   * titleImgView;

@property (nonatomic, strong) UIButton * changeBtn;
@property (nonatomic, strong) UILabel * changeTimeLab;


@property (nonatomic, strong) EMOYuJianUserView * leftUserView;
@property (nonatomic, strong) EMOYuJianUserView * rightUserView;
@property (nonatomic, strong) UILabel * timeLab;

@property (nonatomic, strong) UIButton * muteBtn;

@property (nonatomic, strong) UIButton * endBtn;

@property (nonatomic, strong) UIButton * speakBtn;


@property (nonatomic, strong) RCCallSession * callSession;

/** 倒计时  */
@property (nonatomic, strong) NSTimer   * timer;

@property (nonatomic, assign) NSInteger    second;
@property (nonatomic, assign) NSInteger    tipSecond;
@property (nonatomic, assign) BOOL    isShowChange;

@property (nonatomic, strong) NSString   * yinseImgStr;

@property (nonatomic, strong) NSString   * yinseNameStr;

@end

@implementation EMOYuJianTalkViewController

-(void)viewDidAppear:(BOOL)animated
{
    [super viewDidAppear:animated];
    [[EMOIMSDKManager shared] receiveEnd];
    USER.isCanReceive=NO;


}
-(void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    [[EMOIMSDKManager shared] setInYJChatTalk:NO];
    USER.isCanReceive=YES;
}


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];

    self.tipSecond=0;
    id target = self.navigationController.interactivePopGestureRecognizer.delegate;
    UIPanGestureRecognizer * pan = [[UIPanGestureRecognizer alloc]initWithTarget:target action:nil];
    [self.view addGestureRecognizer:pan];


    self.titleImgView.image=IMAGE(self.currentTypeStr);

    [self updateUIWithStatus:self.status];

    if (self.isBoss)
    {
        [self playAudio];
        
        [self.leftUserView setHidden:NO];
        [self.rightUserView setHidden:NO];

        self.leftUserView.userAvaStr=self.orderModel.play_avatar;
        self.leftUserView.userNameStr=self.orderModel.play_nickname;
        self.rightUserView.userAvaStr=self.orderModel.avatar;
        self.rightUserView.userNameStr=@"我";


        self.second=120;
        [self timerBegin];
    }else
    {
        self.leftUserView.userAvaStr=self.orderModel.play_avatar;
        self.leftUserView.userNameStr=self.orderModel.play_nickname;
        self.rightUserView.userAvaStr=self.orderModel.avatar;
        self.rightUserView.userNameStr=self.orderModel.nickname;
        
        EMOSkillModel * skillModel =[EMOSkillModel new];

        skillModel.name=self.orderModel.order_title;
        skillModel.unit=self.orderModel.unit;
        skillModel.skill_id=self.orderModel.skill_id;
        skillModel.set_price=self.orderModel.certification_skill_price;

        EMOChatMessageModel * chatModel =[EMOChatMessageModel new];
        EMOUserInfo * fromUser =[EMOUserInfo new];
        fromUser.user_id=self.orderModel.play_user_id.integerValue;
        fromUser.avatar=self.orderModel.play_avatar;
        fromUser.nickname=self.orderModel.play_nickname;
        EMOUserInfo * toUser =[EMOUserInfo new];
        toUser.avatar=self.orderModel.avatar;
        toUser.user_id=self.orderModel.user_id.integerValue;
        toUser.nickname=self.orderModel.nickname;

        chatModel.fromUserInfo=fromUser;
        chatModel.toUserInfo=toUser;
        chatModel.content=[skillModel mj_JSONString];

        self.callSession=[[RCCallClient sharedRCCallClient] startCall:ConversationType_PRIVATE targetId:[EMOAPPTool chatUserID:self.orderModel.user_id.integerValue] to:@[[EMOAPPTool chatUserID:self.orderModel.user_id.integerValue]] mediaType:RCCallMediaAudio sessionDelegate:self extra:chatModel.mj_JSONString];
    }
    [self.callSession setSpeakerEnabled:YES];
    [self EMOAddNotifiCationEvent];

}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventYuJianReceiver)
    {
        
        [self endPalyAudio];
        NSLog(@"接收到通话呼入的回调");
        RCCallSession *callSession=param[@"callSection"];
        if (self.isBoss)
        {
            self.callSession=callSession;
            [self.callSession accept:RCCallMediaAudio];
            [self.callSession addDelegate:self];
            dispatch_async(dispatch_get_main_queue(), ^{
                [self.topView setHidden:NO];

                EMOChatMessageModel * extraModel =[EMOChatMessageModel mj_objectWithKeyValues:[callSession.extra mj_JSONData]];
                self.leftUserView.userAvaStr=extraModel.fromUserInfo.avatar;
                self.leftUserView.userNameStr=extraModel.fromUserInfo.nickname;
//                self.rightUserView.userAvaStr=extraModel.toUserInfo.avatar;
//                self.rightUserView.userNameStr=extraModel.toUserInfo.nickname;
                self.orderModel.play_avatar=extraModel.fromUserInfo.avatar;
                self.orderModel.play_nickname=extraModel.fromUserInfo.nickname;
                self.orderModel.play_user_id=IntToString(extraModel.fromUserInfo.user_id);
                EMOSkillModel * skillModel =[EMOSkillModel mj_objectWithKeyValues:[extraModel.content mj_JSONData]];
                self.orderModel.order_title=skillModel.name;
                self.orderModel.unit=skillModel.unit;
                self.orderModel.skill_id=skillModel.skill_id;
                self.orderModel.certification_skill_price=skillModel.set_price;

            });
            
        }
        

    }else if(event==EMOActionEventYuJianStop)
    {
        [self endPalyAudio];
        [self cancelSecondAction];
    }
    
}

-(void)yuJianBackAction
{
    if (self.isBoss)
    {
        if (self.status==2)
        {
            if (self.second>0) {
                WS(weakSelf);
                [EMOCommenMethods showAlertTitle:@"提示" message:@"确定提前结束这次连麦体验吗？" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                    [weakSelf endPalyAudio];

                    [weakSelf cancleOrder:weakSelf.orderModel.orderId];

                } sureBlock:^{
                }];

            }else
            {
                [self cancleOrder:self.orderModel.orderId];
            }

        }else
        {
            WS(weakSelf);
            [EMOCommenMethods showAlertTitle:@"提示" message:@"确定要挂断电话吗？" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                [weakSelf cancleBackOrder:weakSelf.orderModel.orderId];
            } sureBlock:^{
            }];
        }

    }else
    {
        if (self.status==1)
        {
            WS(weakSelf);
            [EMOCommenMethods showAlertTitle:@"提示" message:@"确定要挂断电话吗？" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                [weakSelf cancleBackOrder:weakSelf.orderModel.orderId];
            } sureBlock:^{
            }];
        }else if (self.status==2)
        {
            WS(weakSelf);
            [EMOCommenMethods showAlertTitle:@"提示" message:@"时间还未结束，是否提前结束服务" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                [weakSelf cancleOrder:weakSelf.orderModel.orderId];
            } sureBlock:^{
            }];
        }

    }
}

- (void)updateUIWithStatus:(RCRTCCallStatus)status
{
    switch (status) {
        case RCRTCCallStatus_Dialing: {
            self.timeLab.hidden = YES;
            self.muteBtn.hidden = YES;
            self.speakBtn.hidden = YES;
            [self.leftUserView setHidden:NO];
            [self.rightUserView setHidden:NO];
            self.changeBtn.hidden = YES;
            self.changeTimeLab.hidden = YES;
        }
            break;
        case RCRTCCallStatus_Active: {
            [self.leftUserView setHidden:NO];
            [self.rightUserView setHidden:NO];
            self.timeLab.hidden = NO;
            self.muteBtn.hidden = NO;
            self.speakBtn.hidden = NO;
        }
            break;
        default:
            break;
    }
}

-(void)yuJianOperationAction:(UIButton *)sender
{
    if (sender.tag==1001)
    {
        sender.selected=!sender.selected;
        [self.callSession setMuted:sender.selected];
    }else if (sender.tag==1002){
        if (self.isBoss)
        {
            if (self.status==2)
            {
                if (self.second>0) {
                    WS(weakSelf);
                    [EMOCommenMethods showAlertTitle:@"提示" message:@"确定提前结束这次连麦体验吗？" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                        [weakSelf cancleOrder:weakSelf.orderModel.orderId];

                    } sureBlock:^{
                    }];

                }else
                {
                    [self cancleOrder:self.orderModel.orderId];

                }

            }else if (self.status==1)
            {
                WS(weakSelf);
                [EMOCommenMethods showAlertTitle:@"提示" message:@"确定要挂断电话吗？" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                    [weakSelf cancleBackOrder:weakSelf.orderModel.orderId];
                } sureBlock:^{
                }];
            }
        }else
        {
            if (self.status==1)
            {
                WS(weakSelf);
                [EMOCommenMethods showAlertTitle:@"提示" message:@"确定要挂断电话吗？" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                    [weakSelf cancleBackOrder:weakSelf.orderModel.orderId];
                } sureBlock:^{
                }];
            }else if (self.status==2)
            {
                WS(weakSelf);
                [EMOCommenMethods showAlertTitle:@"提示" message:@"时间还未结束，是否提前结束服务" cancelButtonTitle:@"确认挂断" sureButtonTitle:@"我点错了" cancelBlock:^{
                    if (weakSelf.callSession.callStatus!=RCCallHangup)
                    {
                        [weakSelf cancleOrder:weakSelf.orderModel.orderId];

                    }
                } sureBlock:^{
                }];
            }
        }
    }else if (sender.tag==1003){
        sender.selected=!sender.selected;
        
        [self.callSession setSpeakerEnabled:sender.selected];
    }
}

-(void)bossFinishShowComment
{
    [self cancelSecondAction];
    
    EMOYuJianCommentView * commentView =[[EMOYuJianCommentView alloc]initWithFrame:RootVC.view.bounds];
    [RootVC.view addSubview:commentView];
    [commentView startAnimation];
    WS(weakSelf);
    commentView.actionBlock = ^{
        EMOYuJianTalkFinishViewController * detailVC =[EMOYuJianTalkFinishViewController new];
        detailVC.currentTypeStr=weakSelf.currentTypeStr;
        detailVC.orderModel=weakSelf.orderModel;
        detailVC.isBoss=weakSelf.isBoss;
        [weakSelf.navigationController pushViewController:detailVC animated:YES];
    };

}

/*!
 接收到通话呼入的回调
 
 @param callSession 呼入的通话实体
 @discussion
 接收到通话呼入的回调
 
 @remarks 代理
 */
- (void)didReceiveCall:(RCCallSession *)callSession
{
}

/*!

接收到通话呼入的远程通知的回调
 @param callId        呼入通话的唯一值
 @param inviterUserId 通话邀请者的UserId
 @param mediaType     通话的媒体类型
 @param userIdList    被邀请者的UserId列表
 @param userDict      远程推送包含的其他扩展信息
 @param isVoIPPush    是否 VoIP 推送
 @param pushConfig    推送配置

 @discussion
 接收到通话呼入的远程通知的回调
 
 @remarks 代理
 */
- (void)didReceiveCallRemoteNotification:(NSString *)callId
                           inviterUserId:(NSString *)inviterUserId
                               mediaType:(RCCallMediaType)mediaType
                              userIdList:(NSArray *)userIdList
                                userDict:(NSDictionary *)userDict
                              isVoIPPush:(BOOL)isVoIPPush
                              pushConfig:(RCMessagePushConfig *)pushConfig
{
    NSLog(@"接收到通话呼入的远程通知的回调");

}

/*!
 接收到取消通话的远程通知的回调
 
 @param callId        呼入通话的唯一值
 @param inviterUserId 通话邀请者的UserId
 @param mediaType     通话的媒体类型
 @param userIdList    被邀请者的UserId列表
 @param pushConfig    推送配置
 @param isRemoteCancel  是否为远端取消呼叫
 @discussion
 接收到取消通话的远程通知的回调
 
 @remarks 代理
 */
- (void)didCancelCallRemoteNotification:(NSString *)callId
                          inviterUserId:(NSString *)inviterUserId
                              mediaType:(RCCallMediaType)mediaType
                             userIdList:(NSArray *)userIdList
                             pushConfig:(RCMessagePushConfig *)pushConfig
                         isRemoteCancel:(BOOL)isRemoteCancel
{
    [self endPalyAudio];

    NSLog(@"接收到取消通话的远程通知的回调");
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
        [self.topView setHidden:NO];
    });
    

    [self endPalyAudio];
    
    self.status=RCRTCCallStatus_Active;
    [self updateUIWithStatus:RCRTCCallStatus_Active];
    self.second=480;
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
//    [self endPalyAudio];
    [[EMOIMSDKManager shared] setInYJChatTalk:NO];

    if (self.isBoss)
    {
        [self.callSession removeDelegate:self];
        self.callSession=nil;
        if (self.status==1)
        {
            ///换一位
            [self invalidateTimer];

            [self playAudio];
            
            self.second=120;
            [self timerBegin];

            
        }else{
            ///用户取消 结束会话
            NSLog(@"评价");
            [self bossFinishShowComment];
        }
    }else
    {
        [self invalidateTimer];

        EMOYuJianTalkFinishViewController * detailVC =[EMOYuJianTalkFinishViewController new];
        detailVC.currentTypeStr=self.currentTypeStr;
        detailVC.orderModel=self.orderModel;
        detailVC.isBoss=self.isBoss;
        [self.navigationController pushViewController:detailVC animated:YES];

    }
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
    if (leavel==0)
    {
        return;
    }
    BOOL isBoss =[self.orderModel.user_id isEqualToString:userID]?YES:NO;
    if (isBoss)
    {
        [self.leftUserView playSpeakShowSVGAAction];
    }else
    {
        [self.rightUserView playSpeakShowSVGAAction];
    }

}



/*!
 当前通话为音频或视频通话时, 收到远端用户的第一个音频帧的回调
 @param userId   远端用户ID
 
 @remarks 代理
 */
- (void)receiveRemoteUserVideoFirstAudioFrame:(NSString *)userId
{
    NSLog(@"当前通话为音频或视频通话时, 收到远端用户的第一个音频帧的回调");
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

- (void)timerBegin{
    [self invalidateTimer];
    if (!_timer) {
        _timer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(timerEvent) userInfo:nil repeats:YES];
        [[NSRunLoop currentRunLoop] addTimer:_timer forMode:NSRunLoopCommonModes];
    }
}

- (void)timerEvent{
    
    self.second --;
    if (self.second > 0)
    {
        
        dispatch_async(dispatch_get_main_queue(), ^{
            self.timeLab.hidden = NO;

        });
        if (self.status==1)
        {
            [self.topView setHidden:YES];
            [self.tipView setHidden:YES];
            [self.changeBtn setHidden:YES];
            [self.changeTimeLab setHidden:YES];

            if (!self.audioPlayer.isPlaying)
            {
                [self.audioPlayer play];
            }
            if (self.isBoss)
            {
                self.timeLab.text = FORMAT(@"正在呼叫~请耐心等待(%@s)",IntToString(self.second));
            }else
            {
                self.timeLab.text =@"正在接通";
            }
        }else
        {
            if (self.tipSecond==0) {
                [self requestTip];

            }
            if (self.tipSecond==30) {
                self.tipSecond=0;
            }
            self.tipSecond++;


            if (self.isBoss&&self.second>=390)
            {
                if (!self.isShowChange)
                {
                    [self.changeBtn setHidden:NO];
                    [self.changeTimeLab setHidden:NO];

                    [self.changeTimeLab setText:FORMAT(@"%lds",self.second-390)];
                }else
                {
                    [self.changeBtn setHidden:YES];
                    [self.changeTimeLab setHidden:YES];
                }
            }else
            {
                [self.changeBtn setHidden:YES];
                [self.changeTimeLab setHidden:YES];
            }
            NSString *str_minute = [NSString stringWithFormat:@"%ld",self.second/60];
            if ([str_minute integerValue] < 10) {
                str_minute = FORMAT(@"0%@",str_minute);
            }
            
            //format of second
            NSString *str_second = [NSString stringWithFormat:@"%ld",self.second%60];
            if ([str_second integerValue] < 10) {
                str_second = FORMAT(@"0%@",str_second);
            }
            
            //format of time
            NSString *format_time = [NSString stringWithFormat:@"%@:%@",str_minute,str_second];
            
            self.timeLab.text = format_time;
        }

    }else{
        dispatch_async(dispatch_get_main_queue(), ^{
            self.timeLab.hidden = YES;

        });
        [self invalidateTimer];

        if (self.status==1)
        {
            WS(weakSelf);
            [EMOCommenMethods showAlertTitle:@"提示" message:@"目前与您匹配的用户较少，请稍后重试" cancelButtonTitle:@"" sureButtonTitle:@"结束匹配" cancelBlock:^{
            } sureBlock:^{
                [weakSelf cancleOrder:weakSelf.orderModel.orderId];
            }];
        }else if (self.status==2)
        {
            if (!self.isBoss)
            {
                self.status=3;
                [self cancleOrder:self.orderModel.orderId];

            }
        }
    }
}

- (void)cancelSecondAction{
        
    dispatch_async(dispatch_get_main_queue(), ^{
        self.timeLab.hidden = YES;
        [self.changeBtn setHidden:YES];
        [self.changeTimeLab setHidden:YES];
        [self.tipView setHidden:YES];
        [self.topView setHidden:YES];
    });
    [self invalidateTimer];
}

- (void)invalidateTimer
{
    if (_timer) {
        [_timer invalidate];
        _timer = nil;
    }
}
-(void)yuJianChangeAction
{
    WS(weakSelf);
    [EMOCommenMethods showAlertTitle:@"提示" message:@"确定要狠心换一位Ta吗？" cancelButtonTitle:@"狠心换掉" sureButtonTitle:@"我点错了" cancelBlock:^{
        [weakSelf changeOrder:weakSelf.orderModel.orderId];

    } sureBlock:^{}];
}


-(void)changeOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_playwith_exchange_dispatch param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            NSString *orderIdStr =FORMAT(@"%@",response.data[@"order_id"]);
            weakSelf.orderModel.orderId=orderIdStr;
            weakSelf.status=1;

            weakSelf.isShowChange=YES;
            [weakSelf cancelSecondAction];
            [weakSelf updateUIWithStatus:weakSelf.status];

            weakSelf.leftUserView.userAvaStr=weakSelf.yinseImgStr;
            weakSelf.leftUserView.userNameStr=weakSelf.yinseNameStr;

            [weakSelf.callSession hangup];

            ///换一位
            [weakSelf invalidateTimer];
            
            weakSelf.second=120;
            weakSelf.tipSecond=0;
            [weakSelf timerBegin];
            
        }
    }];
}
-(void)cancleOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_playwith_cancel_dispatch param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf invalidateTimer];

            if (weakSelf.callSession&&weakSelf.callSession.callStatus!=RCCallHangup)
            {
                [weakSelf.callSession hangup];
            }
        }
    }];
}
-(void)cancleBackOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_playwith_cancel_dispatch param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf invalidateTimer];

            if (weakSelf.callSession&&weakSelf.callSession.callStatus!=RCCallHangup)
            {
                [weakSelf.callSession hangup];
            }
            [weakSelf.navigationController popViewControllerAnimated:YES];
        }
    }];
}
-(void)requestTip
{
    WS(weakSelf);
    [EMONetWork emo_get:api_playwith_get_meettips param:@{@"type":self.isBoss?@"0":@"1"} succ:^(EMOResponse * _Nonnull response) {

        if (response.isSucc)
        {
            NSString *contentStr =FORMAT(@"%@",response.data[@"content"]);
            if (!KStringIsNull(contentStr)) {
                weakSelf.tipView.tipStr=contentStr;

                [weakSelf.tipView setHidden:NO];
            }
        }
    }];
}

#pragma mark UI

-(void)initUI
{
    [self.view addSubview:self.bgImageView];
    self.bgImageView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    

    
    [self.view addSubview:self.backBtn];
    self.backBtn.sd_layout
    .leftSpaceToView(self.view, 10)
    .topSpaceToView(self.view, kSafeTopSpace+30)
    .widthIs(44)
    .heightIs(44);
    
    [self.view addSubview:self.titleImgView];
    self.titleImgView.sd_layout
    .centerXEqualToView(self.view)
    .centerYEqualToView(self.backBtn)
    .widthIs(82)
    .heightIs(25);
    
    [self.view addSubview:self.xinImageView];
    self.xinImageView.sd_layout
    .leftSpaceToView(self.view, 40)
    .rightSpaceToView(self.view, 40)
    .topSpaceToView(self.titleImgView,30)
    .heightIs((KSCREEN_W-80)*.79);

    
    [self.view addSubview:self.changeBtn];
    self.changeBtn.sd_layout
    .rightSpaceToView(self.view, 10)
    .centerYEqualToView(self.backBtn)
    .widthIs(67)
    .heightIs(32);
    
    [self.view addSubview:self.changeTimeLab];
    self.changeTimeLab.sd_layout
    .topSpaceToView(self.changeBtn, 0)
    .centerXEqualToView(self.changeBtn)
    .widthIs(80)
    .heightIs(20);
    [self.changeBtn setHidden:YES];
    [self.changeTimeLab setHidden:YES];
    
    [self.view addSubview:self.topView];

    self.topView.sd_layout
    .leftSpaceToView(self.view, 35)
    .rightSpaceToView(self.view, 35)
    .topSpaceToView(self.titleImgView, 30)
    .heightIs(50);

    self.topView.cornerRadius=10;
    [self.topView setHidden:YES];
    
    [self.view addSubview:self.tipView];

    self.tipView.sd_layout
    .leftSpaceToView(self.view, 35)
    .rightSpaceToView(self.view, 35)
    .topSpaceToView(self.xinImageView, 50)
    .heightIs(100);
    [self.tipView setHidden:YES];

    
    [self.view addSubview:self.leftUserView];
    self.leftUserView.sd_layout
    .rightSpaceToView(self.view, KSCREEN_W/2+16)
    .centerYEqualToView(self.xinImageView)
    .widthIs(64)
    .heightIs(105);

    [self.view addSubview:self.rightUserView];
    self.rightUserView.sd_layout
    .leftSpaceToView(self.leftUserView, 32)
    .centerYEqualToView(self.leftUserView)
    .widthIs(64)
    .heightIs(105);

    [self.view addSubview:self.timeLab];
    self.timeLab.sd_layout
    .leftSpaceToView(self.view, 20)
    .rightSpaceToView(self.view, 20)
    .topSpaceToView(self.xinImageView, 20)
    .heightIs(20);

    [self.view addSubview:self.endBtn];
    [self.view addSubview:self.muteBtn];
    [self.view addSubview:self.speakBtn];

    
    self.endBtn.sd_layout
    .bottomSpaceToView(self.view, kSafeBottomSpace)
    .centerXEqualToView(self.view)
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
}

#pragma mark lazy

- (UIImageView *)bgImageView
{
    if (!_bgImageView)
    {
        _bgImageView=[UIImageView new];
        _bgImageView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImageView.image=IMAGE(@"yujian_bg");
    }
    return _bgImageView;
}
- (UIImageView *)xinImageView
{
    if (!_xinImageView)
    {
        _xinImageView=[UIImageView new];
        _xinImageView.contentMode=UIViewContentModeScaleAspectFill;
        _xinImageView.image=IMAGE(@"yujian_xindong");
    }
    return _xinImageView;
}

- (UIButton *)backBtn
{
    if (!_backBtn)
    {
        _backBtn = [UIButton buttonWithImage:@"EMO_nav_back_white"];
        [_backBtn addTarget:self action:@selector(yuJianBackAction) forControlEvents:UIControlEventTouchUpInside];

    }
    return _backBtn;
}
- (UIImageView *)titleImgView
{
    if (!_titleImgView)
    {
        _titleImgView=[UIImageView new];
        _titleImgView.contentMode=UIViewContentModeScaleAspectFill;
        _titleImgView.image=IMAGE(@"心动连麦");
    }
    return _titleImgView;

}
- (UIButton *)changeBtn
{
    if (!_changeBtn)
    {
        _changeBtn = [UIButton buttonWithImage:@"换一个"];
        [_changeBtn addTarget:self action:@selector(yuJianChangeAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _changeBtn;
}
- (EMOYuJianUserView *)leftUserView
{
    if (!_leftUserView)
    {
        _leftUserView=[EMOYuJianUserView new];
    }
    return _leftUserView;
}
- (EMOYuJianUserView *)rightUserView
{
    if (!_rightUserView)
    {
        _rightUserView=[EMOYuJianUserView new];
    }
    return _rightUserView;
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
- (UILabel *)changeTimeLab
{
    if (!_changeTimeLab)
    {
        _changeTimeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
    }
    return _changeTimeLab;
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

- (EMOYuJianTopView *)topView
{
    if (!_topView)
    {
        _topView=[EMOYuJianTopView new];
        WS(weakSelf);
        _topView.closeBlock = ^{
            [weakSelf.topView setHidden:YES];
        };
    }
    return _topView;
}
- (EMOYuJianTipView *)tipView
{
    if (!_tipView)
    {
        _tipView =[EMOYuJianTipView new];
    }
    return _tipView;
}
@end
