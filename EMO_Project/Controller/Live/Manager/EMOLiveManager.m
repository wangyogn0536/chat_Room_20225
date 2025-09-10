//
//  EMOLiveManager.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMOLiveManager.h"
#import "EMORoomBubblesView.h"

@interface EMOLiveManager ()<RCVoiceRoomDelegate>

/** <#statements#>  */
@property (nonatomic, strong) EMORoomBubblesView   * bubblesView;
/** <#statements#>  */
@property (nonatomic, strong) UINavigationController   * liveBaseVC;

///融云房间详情
@property (nonatomic, strong) RCVoiceRoomInfo   * roomInfo;
@property (nonatomic, strong) NSMutableArray   * wheatList;



@end


@implementation EMOLiveManager

+ (instancetype)shared
{
    static EMOLiveManager * instance = nil;
    static dispatch_once_t onceToken ;
    dispatch_once(&onceToken, ^{
        instance = [[EMOLiveManager alloc] init] ;

    }) ;
    return instance ;
}
- (void)loginOutLiveManager{
    if (_liveBaseVC) {
        [[RCRTCAudioMixer sharedInstance] stop];
        self.liveBaseVC = nil;
        self.inRoom=0;
        self.roomIdStr=@"";
    }
}
- (void)setRoomAvatar:(NSString *)roomAvatar{
    
    [self.bubblesView.avatarView emo_AFImage:roomAvatar placehoderImage:DEFAULT_USERHEAD];
    
}


- (EMORoomBubblesView *)bubblesView{
    if (!_bubblesView) {
        _bubblesView = [[EMORoomBubblesView alloc]init];
        [_bubblesView addTarget:self action:@selector(bubblesAction)];
        [_bubblesView.closeBtn addTarget:self action:@selector(bubblesCloseRoom) forControlEvents:UIControlEventTouchUpInside];
    }
    [RootVC.view addSubview:_bubblesView];

    return _bubblesView;
}

// 收起房间
- (void)narrowRoomAction{
    
    [EMOCommenMethods.currentVC dismissViewControllerAnimated:YES completion:nil];
    self.bubblesView.hidden = NO;
    self.inRoom=0;
    USER.info.inRoom = 0;
    [EMOAccountModel saveUerInfo: [USER.info mj_keyValues]];


}

// 进入房间
- (void)bubblesAction{
    self.bubblesView.hidden = YES;
    self.inRoom=1;
    USER.info.inRoom = 1;
    [EMOAccountModel saveUerInfo: [USER.info mj_keyValues]];
    [EMOCommenMethods.currentVC presentViewController:self.liveBaseVC animated:YES completion:nil];
}

- (void)bubblesCloseRoom{
    
    WS(weakSelf);
    [EMOCommenMethods showAlertTitle:@"提示" message:@"是否退出当前房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{} sureBlock:^{
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
        [[RCRTCAudioMixer sharedInstance] stop];

        weakSelf.bubblesView.hidden = YES;
        weakSelf.inRoom=0;
        weakSelf.roomIdStr=@"";
        USER.info.inRoom = 0;
        [EMOAccountModel saveUerInfo: [USER.info mj_keyValues]];

    }];
}


// 关闭房间
- (void)closeRoomActionsuc:(dispatch_block_t)suc
{
    WS(weakSelf);
    if (_liveBaseVC) {
        [self leaveRoomsuc:^{
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.liveBaseVC = nil;
                weakSelf.bubblesView.hidden = YES;
                weakSelf.roomIdStr=@"";
                weakSelf.wheatList=nil;
                weakSelf.inRoom=0;
                USER.info.inRoom = 0;
                [EMOAccountModel saveUerInfo: [USER.info mj_keyValues]];
                suc();
            });
        }];
    }
}
-(void)leaveRoomsuc:(dispatch_block_t)suc
{
    [RCRTCAudioMixer.sharedInstance stop];

    [[RCVoiceRoomEngine sharedInstance] leaveRoom:^{
        [RCVoiceRoomEngine.sharedInstance setDelegate:nil];

        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        HUD(@"退出异常，请重试");
    }];
}

/// 进入房间
/// @param roomId 房间ID
- (void)joinRoomAction:(NSString *)roomId roomName:(NSString *)roomNameStr pwd:(NSString *)pwdStr creat:(BOOL)isCreat
{
    // 如果在房间里
    if (EMOLiveManager.shared.roomIdStr.length > 0) {
        
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:roomId])
        { // 同一间房间
            if (self.bubblesView.hidden == YES) {
                [EMOCommenMethods.currentVC.navigationController popToRootViewControllerAnimated:YES];
            }else{
                [self bubblesAction];
            }
        }else{
            WS(weakSelf);
            if (self.isHost)
            {
                [self exitRoomAction:EMOLiveManager.shared.roomIdStr suc:^{

                    [weakSelf secendJoinRoomAction:roomId roomName:roomNameStr pwd:pwdStr creat:isCreat];
                }];
            }else
            {
                [self closeRoomAction:EMOLiveManager.shared.roomIdStr suc:^{
                    [weakSelf secendJoinRoomAction:roomId roomName:roomNameStr pwd:pwdStr creat:isCreat];
                }];
            }
        }
        return;
    }
    
    [self secendJoinRoomAction:roomId roomName:roomNameStr pwd:pwdStr creat:isCreat];
    
}

- (void)secendJoinRoomAction:(NSString *)roomId roomName:(NSString *)roomNameStr pwd:(NSString *)pwdStr creat:(BOOL)isCreat
{
    [EMOHUDManager.shareInstance show];
    // 不在房间里
    WS(weakSelf);
    [EMONetWork emo_post:api_join_room param:@{@"room_id":KIFISNULL(roomId),@"password":KIFISNULL(pwdStr)} succ:^(EMOResponse * _Nonnull response) {
        [EMOHUDManager.shareInstance hide];

        if (response.isSucc) {
            
            NSInteger sucRoomType = [response.data[@"template"] integerValue];
            NSString * rcRoomNameStr =FORMAT(@"%@",response.data[@"name"]);

            NSString * rcRoomIdStr =[EMOAPPTool chatRoomId:roomId];

//            [RCVoiceRoomEngine.sharedInstance getLatestSeatInfo:^(NSArray<RCVoiceSeatInfo *> * _Nonnull) {
//
//            } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
//
//            }];
            [[RCIMClient sharedRCIMClient] getChatRoomInfo:rcRoomIdStr count:0 order:RC_ChatRoom_Member_Asc success:^(RCChatRoomInfo *chatRoomInfo) {
                [weakSelf joinRoomWithType:sucRoomType roomName:rcRoomNameStr roomId:roomId];

            } error:^(RCErrorCode status) {
                if (status==NOT_IN_CHATROOM)
                {
                    [weakSelf joinRoomWithType:sucRoomType roomName:rcRoomNameStr roomId:roomId];
                }else
                {
                    [weakSelf createRoomWithType:sucRoomType roomName:rcRoomNameStr roomId:roomId];
                }
            }];
        }else if (response.code == 1002){ // 房间有密码
            HUD(@"请输入房间密码");
            [weakSelf showPasswordAction:roomId roomName:roomNameStr creat:isCreat];
        }
    }];

}
- (void)showPasswordAction:(NSString *)roomID roomName:(NSString *)roomNameStr creat:(BOOL)isCreat{
    WeakSelf
    EMORoomPassWordView *view = [[EMORoomPassWordView alloc]initWithFrame:FRAME((KSCREEN_W-280)/2, (KSCREEN_H-180)/2 - 60, 280, 180) edit:NO];
    [view showInView:EMOCommenMethods.currentVC.view];
    view.passwordCallBack = ^(NSString * _Nonnull pwdStr) {
        [weakSelf secendJoinRoomAction:roomID roomName:roomNameStr pwd:pwdStr creat:isCreat];
    };
}

// 退出房间
- (void)exitRoomAction:(NSString *)roomId suc:(dispatch_block_t)suc
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];
    [EMONetWork emo_post:api_room_sociiaty_close param:@{@"room_id":KIFISNULL(roomId)} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc) {
            
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomCloseTimer, @{});
            if (weakSelf.liveBaseVC)
            {
                [weakSelf.liveBaseVC dismissViewControllerAnimated:YES completion:^{
                }];
            }
            [weakSelf closeRoomActionsuc:^{
                suc();
            }];
        }
    }];

}

- (void)closeRoomAction:(NSString *)roomId suc:(dispatch_block_t)suc
{
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomCloseTimer, @{});
    WS(weakSelf);
    [weakSelf.liveBaseVC dismissViewControllerAnimated:YES completion:^{
        [weakSelf closeRoomActionsuc:^{
            suc();
        }];
    }];

}
#pragma mark RongYun
- (void)createRoomWithType:(EMORoomTemplateType)roomType roomName:(NSString *)roomName roomId:(NSString *)roomId
{
    [RCVoiceRoomEngine.sharedInstance setDelegate:self];

    RCVoiceRoomInfo *roomInfo = [[RCVoiceRoomInfo alloc] init];
    
    roomInfo.roomName = roomName;
    NSInteger maxSeat=10;
    // 设置9个麦位
    if (roomType==EMORoomTemplateDefault)
    {
        maxSeat=10;
    }else if (roomType==EMORoomTemplateBoss)
    {
        maxSeat=5;
    }else if (roomType==EMORoomTemplateBossEmpty)
    {
        maxSeat=5;
    }else if (roomType==EMORoomTemplateTwoTalk)
    {
        maxSeat=2;
    }
    roomInfo.seatCount = maxSeat;
    //非自由麦，上麦需要申请
    roomInfo.isFreeEnterSeat = NO;
    
    EMORCRoomInfoModel * infoModel =[EMORCRoomInfoModel new];
    infoModel.showOwnerSeat=0;
    infoModel.is_close_screen=0;
    roomInfo.extra=[infoModel mj_JSONString];

    WS(weakSelf);
    [EMOHUDManager.shareInstance show];
    NSString * rcRoomIdStr =[EMOAPPTool chatRoomId:roomId];

    [[RCVoiceRoomEngine sharedInstance] createAndJoinRoom:rcRoomIdStr room:roomInfo success:^{
        NSLog(@"_融云创建房间成功___");
        [[RCChatRoomClient sharedChatRoomClient] bindChatRoom:rcRoomIdStr withRTCRoom:rcRoomIdStr success:^{
            NSLog(@"_融云绑定房间成功___");

        } error:^(RCErrorCode nErrorCode) {
            NSLog(@"_融云绑定房间失败___");

        }];
        [EMOHUDManager.shareInstance hide];
        dispatch_async(dispatch_get_main_queue(), ^{

            weakSelf.roomIdStr=roomId;
            EMOLiveViewController * liveVC =[EMOLiveViewController new];
            liveVC.roomId=roomId;
            liveVC.roomInfo=weakSelf.roomInfo;

            liveVC.isCreate=YES;
            liveVC.wheatList=weakSelf.wheatList.mutableCopy;
            weakSelf.liveBaseVC = [[UINavigationController alloc]initWithRootViewController:liveVC];
            weakSelf.liveBaseVC.modalPresentationStyle = UIModalPresentationFullScreen;

            [EMOCommenMethods.currentVC presentViewController:weakSelf.liveBaseVC animated:YES completion:nil];
            });

    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        NSLog(@"_融云创建房间失败___%ld",(long)code);
        [EMOHUDManager.shareInstance hide];

        HUD(@"进入房间失败,请稍后重试");

    }];
}

- (void)joinRoomWithType:(EMORoomTemplateType)roomType roomName:(NSString *)roomName roomId:(NSString *)roomId
{
    WS(weakSelf);
    [EMOHUDManager.shareInstance show];
    [RCVoiceRoomEngine.sharedInstance setDelegate:self];

    NSString * rcRoomIdStr =[EMOAPPTool chatRoomId:roomId];

    [[RCVoiceRoomEngine sharedInstance] joinRoom:rcRoomIdStr success:^{
        NSLog(@"_融云加入房间成功___");

        if (CheckArrayNull(weakSelf.wheatList))
        {
            [weakSelf createRoomWithType:roomType roomName:roomName roomId:roomId];
        }else
        {
            [EMOHUDManager.shareInstance hide];
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.bubblesView.hidden = YES;
                weakSelf.roomIdStr=roomId;
                EMOLiveViewController * liveVC =[EMOLiveViewController new];
                liveVC.roomId=roomId;
                liveVC.roomInfo=weakSelf.roomInfo;
                liveVC.wheatList=weakSelf.wheatList.mutableCopy;

                weakSelf.liveBaseVC = [[UINavigationController alloc]initWithRootViewController:liveVC];
                weakSelf.liveBaseVC.modalPresentationStyle = UIModalPresentationFullScreen;

                [EMOCommenMethods.currentVC presentViewController:weakSelf.liveBaseVC animated:YES completion:nil];
            });
        }
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        NSLog(@"_融云进入房间失败___%ld",(long)code);
        [EMOHUDManager.shareInstance hide];
        HUD(@"进入房间失败,请稍后重试");

//        dispatch_async(dispatch_get_main_queue(), ^{
//            weakSelf.bubblesView.hidden = YES;
//            weakSelf.roomIdStr=roomId;
//            EMOLiveViewController * liveVC =[EMOLiveViewController new];
//            liveVC.roomId=roomId;
//            weakSelf.liveBaseVC = [[UINavigationController alloc]initWithRootViewController:[[EMOLiveViewController alloc]init]];
//            weakSelf.liveBaseVC.modalPresentationStyle = UIModalPresentationFullScreen;
//
//            [EMOCommenMethods.currentVC presentViewController:weakSelf.liveBaseVC animated:YES completion:nil];
//        });

    }];
}
-(NSArray *)getCurrentNewSeatInfo
{
    __block __typeof(NSArray *)weakArray = [NSArray array];

    [[RCVoiceRoomEngine sharedInstance] getLatestSeatInfo:^(NSArray<RCVoiceSeatInfo *> * _Nonnull arr) {
        weakArray=[NSArray arrayWithArray:arr];
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        [EMOHUDManager.shareInstance hide];

    }];
    return weakArray;
}


///用户主动上麦
-(void)userEnterSeat:(NSInteger)seatIndex suc:(dispatch_block_t)suc fail:(dispatch_block_t)fail
{
    [[RCVoiceRoomEngine sharedInstance] enterSeat:seatIndex success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        [EMOHUDManager.shareInstance hide];
        fail();
    }];
}
///用户主动下麦
-(void)userLeaveSeatSuc:(dispatch_block_t)suc fail:(dispatch_block_t)fail
{
    [[RCVoiceRoomEngine sharedInstance] leaveSeatWithSuccess:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        [EMOHUDManager.shareInstance hide];
        fail();
    }];
}
///用户更换麦位
-(void)userChangeSeat:(NSInteger)changeSeatIndex suc:(dispatch_block_t)suc fail:(dispatch_block_t)fail
{
    [[RCVoiceRoomEngine sharedInstance] switchSeatTo:changeSeatIndex success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        [EMOHUDManager.shareInstance hide];
        fail();
    }];
}
/// 申请排麦
-(void)userRequestSeatSuccess:(dispatch_block_t)suc
{
    [[RCVoiceRoomEngine sharedInstance] requestSeat:^{
        suc();
        HUD(@"申请成功");

    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        [EMOHUDManager.shareInstance hide];
        HUD(@"申请失败");
    }];
}

///取消排麦
-(void)userCancelRequestSeatSuccess:(dispatch_block_t)suc
{
    [[RCVoiceRoomEngine sharedInstance] cancelRequestSeat:^{
        HUD(@"取消排麦申请");
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        [EMOHUDManager.shareInstance hide];
        HUD(@"取消失败");

    }];
}

#pragma mark Manager
/* 管理员*/
///同意用户上麦
-(void)managerAcceptRequestSeat:(NSString *)userId Success:(dispatch_block_t)suc
{
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:userId.integerValue];

    [[RCVoiceRoomEngine sharedInstance] acceptRequestSeat:rcUserIdStr success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        HUD(@"接口请求失败");
    }];
}
///拒绝用户上麦
-(void)managerRejectRequestSeat:(NSString *)userId Success:(dispatch_block_t)suc
{
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:userId.integerValue];

    [[RCVoiceRoomEngine sharedInstance] rejectRequestSeat:rcUserIdStr success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        HUD(@"接口请求失败");
    }];
}

/// 获取当前排麦的用户列表
- (void)managerGetRequestSeatUserIds:(EMOLiveManagerSuccessrBlock)suc
{
    [[RCVoiceRoomEngine sharedInstance] getRequestSeatUserIds:^(NSArray<NSString *> * array) {
        suc(array);
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
    }];
}


///抱上麦
-(void)managerPicUserToSeat:(NSString *)userIdStr suc:(dispatch_block_t)suc
{
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:userIdStr.integerValue];

    [[RCVoiceRoomEngine sharedInstance] pickUserToSeat:rcUserIdStr success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        HUD(@"接口请求失败，请重试");
    }];
}
///抱下麦
-(void)managerPicUserLeaveSeat:(NSString *)userIdStr suc:(dispatch_block_t)suc
{
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:userIdStr.integerValue];

    [[RCVoiceRoomEngine sharedInstance] kickUserFromSeat:rcUserIdStr success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        HUD(@"接口请求失败，请重试");
    }];
}

///踢出房间
-(void)managerKickUserToRoom:(NSString *)userIdStr suc:(dispatch_block_t)suc
{
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:userIdStr.integerValue];

    [[RCVoiceRoomEngine sharedInstance] kickUserFromRoom:rcUserIdStr success:^{
        suc();

    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        HUD(@"踢出失败，请重试");
    }];
}
///锁定/解锁 单个麦位，强制该位用户下麦
-(void)managerLockSeat:(NSInteger)seatIndex lock:(BOOL)isLocked suc:(dispatch_block_t)suc
{
    [[RCVoiceRoomEngine sharedInstance] lockSeat:seatIndex lock:isLocked success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        
    }];
}
/// 将所有麦位锁麦或者解除锁麦,不会锁定有人的麦位
-(void)managerLockOtherSeat:(BOOL)isLocked
{
    [[RCVoiceRoomEngine sharedInstance] lockOtherSeats:isLocked];
}

///静音某个麦位
-(void)managerMuteSeat:(NSInteger)seatIndex mute:(BOOL)isMute
{
    [[RCVoiceRoomEngine sharedInstance] muteSeat:seatIndex mute:isMute success:^{
        
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        
    }];
}
 ///静音除了自己的所有麦位
-(void)mangerMuteOtherSeat:(BOOL)isMute
{
    [[RCVoiceRoomEngine sharedInstance] muteOtherSeats:isMute];
}
///静音所有远程音频
-(void)managerMuteAllRemoteStreams:(BOOL)isMute
{
    [[RCVoiceRoomEngine sharedInstance] muteAllRemoteStreams:isMute];
}

-(void)managerUpdteSeatInfo:(NSInteger)seatIndex extra:(NSString *)seatExtra suc:(dispatch_block_t)suc
{
    [[RCVoiceRoomEngine sharedInstance] updateSeatInfo:seatIndex withExtra:seatExtra success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        
    }];
}
///更新房间信息

-(void)managerChangeRoomInfo:(RCVoiceRoomInfo *)roomInfo suc:(dispatch_block_t)suc
{
    [[RCVoiceRoomEngine sharedInstance] setRoomInfo:roomInfo success:^{
        suc();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        [EMOHUDManager.shareInstance hide];
    }];
}

/// 停止本地麦克风收音
/// @param isDisable 是否停止
- (void)enableLocalAudio:(BOOL)enabled {
    [[RCVoiceRoomEngine sharedInstance] disableAudioRecording:enabled];
    
    
}
///设置是否使用扬声器
- (void)speakPhoneOn:(BOOL)on
{
    [[RCVoiceRoomEngine sharedInstance] enableSpeaker:on];
}


-(void)sendMessage:(RCMessageContent *)message sucess:(dispatch_block_t)sucess fail:(EMOLiveManagerErrorBlock)fail
{
    [[RCVoiceRoomEngine sharedInstance] sendMessage:message success:^{
        sucess();
    } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {
        fail(code,msg);
    }];
}


- (void)sendRoomMessage:(RCMessageContent *)message targetId:(NSString *)targetId sucess:(dispatch_block_t)sucess fail:(EMORoomMessageErrorBlock)fail {
    
    [[RCCoreClient sharedCoreClient] sendMessage:ConversationType_CHATROOM targetId:targetId content:message pushContent:nil pushData:nil attached:^(RCMessage * _Nullable message) {
        
    } success:^(long messageId) {
        sucess();

    } error:^(RCErrorCode nErrorCode, long messageId) {
        fail(nErrorCode, messageId);
    }];
}


#pragma mark Delegate

///房间信息初始化完毕
- (void)roomKVDidReady {
    // 如果需要进入房间自动上麦，可在此方法中调用enterSeat
    NSLog(@"房间信息初始化完毕");
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomInit, @{});
}
/// 任何房间信息的修改都会触发此回调。
/// /// 第一次加入房间时也会触发回调
- (void)roomInfoDidUpdate:(RCVoiceRoomInfo *)roomInfo
{
    NSLog(@"__房间信息的修改___%@",roomInfo.roomName);

    self.roomInfo=roomInfo;
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomInfoUpdate, @{@"roomInfo":roomInfo});

}

/// 房间关闭
- (void)roomDidClosed
{
    self.wheatList=nil;
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomClose, @{});
}
/// 任何麦位的变化都会触发此回调。
- (void)seatInfoDidUpdate:(NSArray<RCVoiceSeatInfo *> *)seatInfolist {
    // 保存最新麦位信息，并刷新UI。
    NSLog(@"___麦位的变化____");
    self.wheatList=[NSMutableArray arrayWithArray:seatInfolist];

    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomSeatUpdate, @{@"seatInfolist":seatInfolist});
}

/// 某个主播上麦回调，包含自己上麦也会触发此回调
/// @param seatIndex 麦位号
/// @param userId 用户Id
- (void)userDidEnterSeat:(NSInteger)seatIndex
                   user:(NSString *)userId
{
    NSLog(@"___某个主播上麦回调，包含自己上麦也会触发此回调____");
   
    NSDictionary * dict =@{@"seatIndex":@(seatIndex),@"userId":userId};
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomSeatIn,dict);
}

/// 某个主播下麦回调，包含自己下麦也会触发此回调
/// @param seatIndex 麦位号
/// @param userId 用户Id
- (void)userDidLeaveSeat:(NSInteger)seatIndex
                   user:(NSString *)userId
{
    NSLog(@"某个主播下麦回调，包含自己下麦也会触发此回调");
    
    NSDictionary * dict =@{@"seatIndex":@(seatIndex),@"userId":userId};
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomSeatOut,dict);
}

/// 座位静音状态回调
/// @param index 座位号
/// @param isMute 静音状态
- (void)seatDidMute:(NSInteger)index
            isMute:(BOOL)isMute
{
    NSLog(@"座位静音状态回调");
}

/// 座位关闭回调
/// @param index 座位号
/// @param isLock 是否关闭
- (void)seatDidLock:(NSInteger)index
            isLock:(BOOL)isLock
{
    NSLog(@"座位关闭回调");
}


/// 观众进房回调
/// @param userId 观众Id
- (void)userDidEnter:(NSString *)userId
{
    NSLog(@"观众进房回调");
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomUserJoin, @{@"userId":userId});

}

/// 观众退房回调
/// @param userId 观众Id
- (void)userDidExit:(NSString *)userId
{
    NSLog(@"观众退房回调");
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomUserOut, @{@"userId":userId});
}

/// 用户麦克风状态变化回调
/// @param index 麦位序号
/// @param speaking 是否正在说话
/// @param audioLevel 音量值
- (void)seatSpeakingStateChanged:(BOOL)speaking
                         atIndex:(NSInteger)index
                      audioLevel:(NSInteger)level
{
    
    NSDictionary * dict =@{@"speaking":@(speaking),@"index":@(index),@"level":@(level)};

    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomUserSpeaking, dict);
}


/// 收到房间通知
/// @param name 通知的名称
/// @param content 通知的内容
- (void)roomNotificationDidReceive:(NSString *)name
                           content:(NSString *)content
{
    NSLog(@"收到房间通知");
}


/// 收到自己被抱上麦的请求
- (void)pickSeatDidReceiveBy:(NSString *)userId
{
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomPickSeat, @{@"userId":userId});
}

/// 收到自己被抱下麦的通知
- (void)kickSeatDidReceive:(NSUInteger)seatIndex
{
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomKickSeat, @{@"seatIndex":@(seatIndex)});
}


/// 发送的排麦请求得到房主或管理员同意
- (void)requestSeatDidAccept
{
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomSeatDidAccept, @{});
}


/// 发送的排麦请求被房主或管理员拒绝
- (void)requestSeatDidReject
{
    HUD(@"发送的排麦请求被拒绝");
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomSeatDidReject, @{});
}


/// 排麦列表发生变化
- (void)requestSeatListDidChange
{
    NSLog(@"排麦列表发生变化");
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomSeatListChange, @{});

}
/// 接受邀请
/// @param invitationId 邀请的Id
/// @param userId 发送邀请的用户
/// @param content 邀请内容，用户可以自定义
- (void)invitationDidReceive:(NSString *)invitationId
                          from:(NSString *)userId
                       content:(NSString *)content
{
    NSLog(@"接受邀请");
}


/// 邀请被接受回调
/// @param invitationId 邀请Id
- (void)invitationDidAccept:(NSString *)invitationId
{
    NSLog(@"");
}


/// 邀请被拒绝回调
/// @param invitationId 邀请Id
- (void)invitationDidReject:(NSString *)invitationId
{
    NSLog(@"");
}


/// 邀请被取消回调
/// @param invitationId 邀请Id
- (void)invitationDidCancel:(NSString *)invitationId
{
    NSLog(@"");
}


/// 用户被踢出房间的回调
/// @param targetId 被踢出房间的用户id
/// @param userId 执行踢某人出房间的用户id
- (void)userDidKickFromRoom:(NSString *)targetId byUserId:(NSString *)userId
{
    NSLog(@"用户被踢出房间的回调");
    
    NSDictionary * dict =@{@"targetId":targetId,@"userId":userId};
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomUserDidKick, dict);
}



- (void)messageDidReceive:(RCMessage *)message
{
    NSLog(@"收取信息回调___%@",message.content);

    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventRoomMessageNoti, @{@"message":message});

}

// 房间日志
- (void)reportRoomActionEvent:(NSString *)event UserId:(NSString *)userId Wheat:(NSString *)wheat
{
    NSDictionary * parmas =@{@"room_id":KIFISNULL(self.roomIdStr),
                             @"user_id":KIFISNULLRTZERO(userId),
                             @"event":KIFISNULL(event),
                             @"wheat":KIFISNULLRTZERO(wheat),
                             @"time":@"0"
    };
    [EMONetWork emo_post:api_room_operate_dolog param:parmas succ:^(EMOResponse * _Nonnull response) {
    }];
}


@end
