//
//  EMOIMSDKManager.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import "EMOIMSDKManager.h"
#import "EMOSingleChatVC.h"
#import "EMONotifyConfigModel.h"

#import "EMOMessagChildViewController.h"

#import "EMOEmoMessageWaitView.h"

#import "EMOReceiveTalkView.h"

#import <AVFoundation/AVFoundation.h>

#import "EMOCreatRoomFloatingView.h"

#import "EMOReceiveEmoPopView.h"
#import "EMOEmoReceiveViewController.h"
#import "EMOEmoLookViewController.h"

#import "EMOReceiveTalkView.h"
#import "EMOChatTalkView.h"

#import "EMOYuJianTalkViewController.h"
#import "EMOBlackMessage.h"

#import "EMGiftRecordMessage.h"


typedef void (^EMOIMSucess)(EMOAccountModel * userM);

@interface EMOIMSDKManager ()<RCConnectionStatusChangeDelegate,RCIMClientReceiveMessageDelegate,RCIMUserInfoDataSource,RCCallReceiveDelegate>

@property (nonatomic, strong) AVAudioPlayer *audioPlayer;

@property (nonatomic, strong) AVAudioPlayer *smsPlayer;

@property (nonatomic, strong) EMOCreatRoomFloatingView   * floatView;

@property (nonatomic, strong) id ftimer;

@end

@implementation EMOIMSDKManager

+ (instancetype)shared
{
    static EMOIMSDKManager * instance = nil;
    static dispatch_once_t onceToken ;
    dispatch_once(&onceToken, ^{
        instance = [[EMOIMSDKManager alloc] init];
    }) ;
    return instance ;
}
-(void)initRYIMSDK
{
    EMOIMSDKModel * model = USER.info.im_info;

    [[RCCoreClient sharedCoreClient] initWithAppKey:model.app_key];
    
    [[RCCoreClient sharedCoreClient] registerMessageType:[EMOChatMessage class]];
    [[RCCoreClient sharedCoreClient] registerMessageType:[EMOTransferMessage class]];
    [[RCCoreClient sharedCoreClient] registerMessageType:[EMOGiftMessage class]];
    [[RCCoreClient sharedCoreClient] registerMessageType:[EMOTalkMessage class]];
    [[RCCoreClient sharedCoreClient] registerMessageType:[EMOChatGiftMessage class]];
    [[RCCoreClient sharedCoreClient] registerMessageType:[EMOBlackMessage class]];
    [[RCCoreClient sharedCoreClient] registerMessageType:[EMGiftRecordMessage class]];

    [[RCCallClient sharedRCCallClient] setDelegate:self];
    [[RCCallClient sharedRCCallClient] setApplePushKitEnable:YES];

    [[RCIM sharedRCIM] setEnablePersistentUserInfoCache:YES];
    [[RCIM sharedRCIM] setUserInfoDataSource:self];

    ///连接状态监听
    [[RCCoreClient sharedCoreClient] addConnectionStatusChangeDelegate:self];
    ///消息监听
    [[RCCoreClient sharedCoreClient] addReceiveMessageDelegate:self];

    [[NSNotificationCenter defaultCenter]
        addObserver:self
        selector:@selector(didReceiveReadReceiptNotification:)
        name:RCLibDispatchReadReceiptNotification
        object:nil];
}

- (void)loginIMSDK:(dispatch_block_t)succ fail:(dispatch_block_t)fail
{
    EMOIMSDKModel * model = USER.info.im_info;
    [[RCCoreClient sharedCoreClient] connectWithToken:model.token dbOpened:^(RCDBErrorCode code) {
        
    } success:^(NSString *userId) {
        NSLog(@"IM 用户登录成功");
        RCUserInfo * userInfo =[[RCUserInfo alloc]initWithUserId:userId name:USER.info.nickname portrait:USER.info.avatar];

        RCIM.sharedRCIM.currentUserInfo=userInfo;
        RCCoreClient.sharedCoreClient.currentUserInfo=userInfo;
        
        EMOIMSDKModel * model = USER.info.im_info;

        NSString * systemNoti =@"SystemNotiChatRoom";

        NSString *systemNotiPix = FORMAT(@"%@%@", model.prefix, systemNoti);

        [[RCChatRoomClient sharedChatRoomClient] joinChatRoom:systemNotiPix messageCount:0 success:^{
            NSLog(@"聊天室登录成功");

        } error:^(RCErrorCode status) {
            NSLog(@"聊天室登录失败%ld",status);
        }];

        succ();

    } error:^(RCConnectErrorCode errorCode) {
        NSLog(@"IM 用户登录失败");
        fail();

    }];
}

- (void)loginOut
{
    [[RCCoreClient sharedCoreClient] logout];
}

#pragma mark -- RCIMUserInfoDataSource
- (void)getUserInfoWithUserId:(NSString *)userId completion:(void (^)(RCUserInfo *userInfo))completion{
    //开发者调自己的服务器接口，根据 userID 异步请求用户信息
    EMOIMSDKModel * model = USER.info.im_info;

    NSString *userIdStr = [userId substringFromIndex:model.prefix.length];
    if (KStringIsNullOrZero(userIdStr))
    {
        return completion(nil);

    }else
    {
        [EMONetWork emo_get:api_user_userinfos param:@{@"user_ids":userIdStr} succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc&&!CheckArrayNull(response.data)) {
                NSArray * array =response.data;
                
                EMOUserInfoModel *infoModel = [EMOUserInfoModel mj_objectWithKeyValues:array.firstObject];
                RCUserInfo *userInfo =[[RCUserInfo alloc] initWithUserId:userId name:infoModel.nickname portrait:infoModel.avatar];
                return completion(userInfo);
            }
        }];

    }
}

#pragma mark -- IM Delegate

/*!
 接收消息的回调方法

 @param message     当前接收到的消息
 @param left        还剩余的未接收的消息数，left>=0
 */

- (void)onReceived:(RCMessage *)message left:(int)nLeft object:(id)object
{
    NSLog(@"SDK接收消息的回调方法___%@",message);
    if (message.conversationType==ConversationType_PRIVATE)
    {
        if ([message.objectName isEqualToString:@"RC:VCSummary"])
        {
            EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventNewMessage, @{@"msg":message});
            EMO_NOTIFICATION_OBJ(EMOMessagChildViewController.class, EMOActionEventNewMessage, @{@"msg":message});

            
            EMO_NOTIFICATION_OBJ(EMOChatTalkView.class, EMOActionEventMessageCancle, @{});
            EMO_NOTIFICATION_OBJ(EMOReceiveTalkView.class, EMOActionEventMessageCancle, @{});
            return;
        }
        [self playSMSAudio];

        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventNewMessage, @{});

        EMO_NOTIFICATION_OBJ(EMOMessagChildViewController.class, EMOActionEventNewMessage, @{});

        EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});
    
        EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventNewMessage, @{@"msg":message});
    }else if (message.conversationType==ConversationType_SYSTEM)
    {

        [self playSMSAudio];

        EMO_NOTIFICATION_OBJ(EMOMessagChildViewController.class, EMOActionEventNewNotiMessage, @{});

        EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});

    }else if (message.conversationType==ConversationType_CHATROOM)
    {
        EMOChatMessage * msg=(EMOChatMessage *)message.content;
        EMOChatMessageModel * extraModel =[EMOChatMessageModel mj_objectWithKeyValues:[msg.extra mj_JSONData]];
        if (extraModel)
        {
            if ([extraModel.opt isEqualToString:@"EmoPublic"])
            {
                if (USER.info.emoReceverStatus&&USER.info.inRoom==0&&self.inReceive==0&&USER.isCanReceive)
                {
//                    dispatch_async(dispatch_get_main_queue(), ^{
//                        [self.floatView setHidden:NO];
//                    });
                }
            }else if ([extraModel.opt isEqualToString:@"EmoCheckNote"])
            {
                EMO_NOTIFICATION_OBJ(EMOEmoLookViewController.class, EMOActionEventSuperChatEmoCheckMessage, @{@"msg":message});
            }else if ([extraModel.opt isEqualToString:@"EmoReceive"])
            {
                EMO_NOTIFICATION_OBJ(EMOEmoLookViewController.class, EMOActionEventSuperChatEmoReceiverMessage, @{@"msg":message});
//                EMO_NOTIFICATION_OBJ(EMOEmoMessageWaitView.class, EMOActionEventSuperChatEmoReceiverMessage, @{@"msg":message});
                EMO_NOTIFICATION_OBJ(EMOReceiveEmoPopView.class, EMOActionEventSuperChatEmoReceiverMessage, @{@"msg":message});
            }else if ([extraModel.opt isEqualToString:@"EmoDelete"])
            {
                EMO_NOTIFICATION_OBJ(EMOReceiveEmoPopView.class, EMOActionEventSuperChatEmoDeleteMessage, @{@"msg":message});
            }else if ([extraModel.opt isEqualToString:@"EmoEnd"])
            {
                EMO_NOTIFICATION_OBJ(EMOReceiveEmoPopView.class, EMOActionEventSuperChatEmoEndMessage, @{@"msg":message});
            }else if ([extraModel.opt isEqualToString:@"ChatOrderRefresh"])
            {
                EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventMesasgeOrderRefresh, @{@"msg":message});
            }else if ([extraModel.opt isEqualToString:@"FULL_SERVICE_SMALL_GIFT"])
            {
//                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomFullMessage, @{@"msg":message});
                EMORoomChatModel * model =[EMORoomChatModel mj_objectWithKeyValues:[message.content.extra mj_JSONData]];
                dispatch_async(dispatch_get_main_queue(), ^{
                    [EMOAnimationManager.shared fullServiceGift:model];
                });

                
            }else if ([extraModel.opt isEqualToString:@"FULL_SERVICE_LOTTERY_NOTICE"])
            {
//                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomFullMessage, @{@"msg":message});
                EMORoomChatModel * model =[EMORoomChatModel mj_objectWithKeyValues:[message.content.extra mj_JSONData]];
                dispatch_async(dispatch_get_main_queue(), ^{
                    [EMOAnimationManager.shared fullServiceGift:model];
                });

            }else if ([extraModel.opt isEqualToString:@"GIFT"]||[extraModel.opt isEqualToString:@"ROOM_LOTTERY"])
            {
//                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomFullMessage, @{@"msg":message});
//                EMORoomChatModel * model =[EMORoomChatModel mj_objectWithKeyValues:[message.content.extra mj_JSONData]];
//                dispatch_async(dispatch_get_main_queue(), ^{
//                    [EMOAnimationManager.shared fullServiceGift:model];
//                });

            }else if ([extraModel.opt isEqualToString:@"TalkOrderNumRefresh"])
            {
                
                if ([self isHaveCurrentSKill:extraModel.yujianModel.skill_id]) {
                    if ([extraModel.yujianModel.is_yujian isEqualToString:@"1"])
//                        心动连麦
                    {
                        if (USER.info.nofity_yujian.xindong)
                        {
                            EMOYujianCardModel * model =extraModel.yujianModel;
                            if (model.sex.integerValue ==USER.info.sex&&[self isHaveCurrentVoice:model.timbre_id])
                            {
                                [self playSMSAudio];
                                USER.talkOrderNum=USER.talkOrderNum+1;
                                EMO_NOTIFICATION_OBJ(EMOMessagChildViewController.class, EMOActionEventNewMessage, @{});

                                EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});
                            }
                        }
                    }else if ([extraModel.yujianModel.title isEqualToString:@"2"])
                    {
                        if (USER.info.nofity_yujian.zhiai)
                        {
                            EMOYujianCardModel * model =extraModel.yujianModel;
                            if (model.sex.integerValue ==USER.info.sex&&[self isHaveCurrentVoice:model.timbre_id])
                            {
                                [self playSMSAudio];
                                USER.talkOrderNum=USER.talkOrderNum+1;
                                EMO_NOTIFICATION_OBJ(EMOMessagChildViewController.class, EMOActionEventNewMessage, @{});

                                EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});
                            }
                        }

                    }

                }

            }else if ([extraModel.opt isEqualToString:@"NormalOrderNumRefresh"])
            {
                if (extraModel.toUserInfo.user_id==USER.info.user_id)
                {
                    [self playSMSAudio];
                    EMO_NOTIFICATION_OBJ(EMOMessagChildViewController.class, EMOActionEventNewMessage, @{});

                    EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});

                }
            }
            
        }
    }
}
-(BOOL)isHaveCurrentSKill:(NSString *)skillStr
{
    BOOL isHave =NO;
    for (EMOSkillModel * skillModel in USER.info.skill_info)
    {
        if ([skillModel.skill_id isEqualToString:skillStr])
        {
            isHave =YES;
            break;
        }
    }
    return isHave;
}
-(BOOL)isHaveCurrentVoice:(NSString *)voiceId
{
    BOOL isHave =NO;
    for (EMOSkillModel * skillModel in USER.info.skill_info)
    {
        if ([skillModel.voice_id isEqualToString:voiceId])
        {
            isHave =YES;
            break;
        }
    }
    return isHave;
}

- (void)receiveNote{
    WS(weakSelf);
    [EMONetWork emo_get:api_notes_rand_notes param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSString * noteId =FORMAT(@"%@",response.data[@"id"]);
            NSString * user_id =FORMAT(@"%@",response.data[@"user_id"]);
            NSString * avatar =FORMAT(@"%@",response.data[@"avatar"]);
            NSString * content =FORMAT(@"%@",response.data[@"content"]);
            NSString * created_at =FORMAT(@"%@",response.data[@"created_at"]);
            NSString * status =FORMAT(@"%@",response.data[@"status"]);
            
            if ([status isEqualToString:@"0"])
            {
                [weakSelf receiveAction];
                [weakSelf sendLookMessage:noteId];

                EMOEmoReceiveViewController * receiveVC =[EMOEmoReceiveViewController new];
                
                receiveVC.noteSendTime=created_at;
                receiveVC.noteIdStr   =noteId;
                receiveVC.userIdStr   =user_id;
                receiveVC.contentStr  =content;
                receiveVC.userAvatarStr=avatar;
                receiveVC.modalPresentationStyle = UIModalPresentationFullScreen;

                [EMOCommenMethods.currentVC presentViewController:receiveVC animated:YES completion:nil];

            }else
            {
                HUD(@"该纸条已销毁，请重新获取");
            }

        }else
        {
            HUD(@"该纸条已销毁");
            weakSelf.floatView.hidden = YES;
        }
    }];
}
-(void)sendLookMessage:(NSString *)noteIdStr
{
    EMOChatMessage * message =[EMOChatMessage messageWithContent:noteIdStr];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;
    messageModel.noteIdStr=noteIdStr;
    messageModel.opt=@"EmoCheckNote";
    messageModel.fromUserInfo=userM;
    message.extra=[messageModel mj_JSONString];
//    ConversationType_ULTRAGROUP

    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
    }];

}

// 进入回复状态
- (void)receiveAction
{
    self.floatView.hidden = YES;
    self.inReceive=1;
}
// 退出回复状态
- (void)receiveEnd
{
    self.inReceive=0;
    self.floatView.hidden = YES;
}


// 消息已读回执响应（收到阅读回执响应）
- (void)didReceiveReadReceiptNotification:(NSNotification *)notification {

    NSLog(@"====================================================== 收到了回执 ======================================================");

    RCConversationType conversationType = (RCConversationType)[notification.userInfo[@"cType"] integerValue];
    if (conversationType==ConversationType_PRIVATE)
    {
        long long readTime = [notification.userInfo[@"messageTime"] longLongValue];
        NSString *targetId = notification.userInfo[@"tId"];
        NSString *senderUserId = notification.userInfo[@"fId"];
        
        NSDictionary *dict = @{
            @"time":@(readTime),
            @"user_id":senderUserId
        };
        EMO_NOTIFICATION_OBJ(EMOSingleChatVC.class, EMOActionEventMessageRead, dict);
    }
}

- (void)onConnectionStatusChanged:(RCConnectionStatus)status
{
    switch (status)
    {
        case ConnectionStatus_KICKED_OFFLINE_BY_OTHER_CLIENT:
            NSLog(@"====================================================== 踢下线通知 ======================================================");
            HUD(@"您的账号已在另一台设备登录");
            EMO_NOTIFICATION_OBJ(EMOChatTalkView.class, EMOActionEventMessageCancle, @{});
            EMO_NOTIFICATION_OBJ(EMOReceiveTalkView.class, EMOActionEventMessageCancle, @{});

            EMO_NOTIFICATION_OBJ(EMOYuJianTalkViewController.class, EMOActionEventYuJianStop, @{});

            [AppDelegate loginOutAction];

            break;
        case ConnectionStatus_Connected:
            NSLog(@"====================================================== 已经成功连接到融云服务器 ======================================================");

            break;
        case ConnectionStatus_Unconnected:
            NSLog(@"====================================================== 网络连接失败 ======================================================");

            break;
        case ConnectionStatus_DISCONN_EXCEPTION:
            NSLog(@"====================================================== 账号封禁 ======================================================");
            HUD(@"您的账号已被封禁");
            EMO_NOTIFICATION_OBJ(EMOChatTalkView.class, EMOActionEventMessageCancle, @{});
            EMO_NOTIFICATION_OBJ(EMOReceiveTalkView.class, EMOActionEventMessageCancle, @{});

            EMO_NOTIFICATION_OBJ(EMOYuJianTalkViewController.class, EMOActionEventYuJianStop, @{});

            [AppDelegate loginOutAction];
            break;
        default:
            break;
    }
}


//当App处于前台时，接收到消息并播放提示音的回调方法
//当返回值为NO时，SDK会播放默认的提示音；当返回值为YES时，SDK针对此消息不再播放提示音

- (BOOL)onRCIMCustomAlertSound:(RCMessage *)message
{
    return NO;
}

#pragma mark



#pragma mark 通话
/*!
 接收到通话呼入的回调
 
 @param callSession 呼入的通话实体
 @discussion
 接收到通话呼入的回调
 
 @remarks 代理
 */
- (void)didReceiveCall:(RCCallSession *)callSession
{
    NSLog(@"接收到通话呼入的回调");
    
    if (!self.inYJChatTalk)
    {
        dispatch_async(dispatch_get_main_queue(), ^{

            EMOReceiveTalkView *talkView =[[EMOReceiveTalkView alloc] initWithFrame:CGRectMake(15, kNavHeight, KSCREEN_W-30, 143)];

            talkView.currentCallSection=callSession;
            
            [RootVC.view addSubview:talkView];
            [talkView startAnimation];
        });
    }else
    {
        EMO_NOTIFICATION_OBJ(EMOYuJianTalkViewController.class, EMOActionEventYuJianReceiver, @{@"callSection":callSession});
    }
    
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
    [[EMOIMSDKManager shared] setInYJChatTalk:NO];

    EMO_NOTIFICATION_OBJ(EMOReceiveTalkView.class, EMOActionEventMessageCancle, @{});

    NSLog(@"接收到取消通话的远程通知的回调");
    

}
- (void)countDownWithAllSecond:(NSInteger)allSecond perSecond:(void(^)(NSInteger second))perSecond end:(void(^)(void))end {
    if (allSecond == 0) {
        return;
    }
    __block NSInteger timeout = allSecond;
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    dispatch_source_t timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0,queue);
    
    _ftimer = timer;
    dispatch_source_set_timer(timer,dispatch_walltime(NULL, 0),1.0 * NSEC_PER_SEC, 0);
    dispatch_source_set_event_handler(timer, ^{
        if(timeout <= 0){
            dispatch_source_cancel(timer);
            dispatch_async(dispatch_get_main_queue(), ^{
                if (end) {
                    end();
                }
            });
        } else {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (perSecond) {
                    perSecond(timeout);
                }
                timeout --;
            });
        }
    });
    dispatch_resume(timer);
}
-(void)cancleTime
{
    dispatch_async(dispatch_get_main_queue(), ^{
        dispatch_source_cancel(self->_ftimer) ;
    });
}



- (AVAudioPlayer *)smsPlayer
{
    if (!_smsPlayer) {
        NSString *path = [[NSBundle mainBundle]pathForResource:@"sms-received" ofType:@"caf"];
        NSURL *url = [NSURL fileURLWithPath:path];
        _smsPlayer = [[AVAudioPlayer alloc]initWithContentsOfURL:url error:nil];
        // 设置播放属性
        _smsPlayer.numberOfLoops = 0; // 不循环
        [_smsPlayer prepareToPlay]; // 准备播放，加载音频文件到缓存
    }
    return _smsPlayer;
}


-(void)playSMSAudio
{
    if (![self.smsPlayer isPlaying]) {
        [self.smsPlayer play];
    }
}
-(void)endSMSPalyAudio
{
    if ([self.smsPlayer isPlaying]) {
        [self.smsPlayer stop];
    }
}

- (EMOCreatRoomFloatingView *)floatView
{
    if (!_floatView) {
        _floatView = [[EMOCreatRoomFloatingView alloc]initWithFrame:FRAME(KSCREEN_W-69, (KSCREEN_H)/2 +60, 69, 69)];
        WS(weakSelf);
        [_floatView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf receiveNote];
        }];
    }
    _floatView.hidden = YES;

    [RootVC.view addSubview:_floatView];

    return _floatView;

}

-(void)startCall:(NSString *)userId order:(EMOOrderModel *)orderModel;
{


}
@end
