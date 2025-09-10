//
//  EMOLiveViewController+EMODeal.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOLiveViewController+EMODeal.h"
#import "EMORoomUserMicView.h"
#import "EMGiftRecordMessage.h"

@implementation EMOLiveViewController (EMODeal)

// 加入声网成功 设置用户属性
- (void)joinLiveAction{
    
    [[RCVoiceRoomEngine sharedInstance] setAudioQuality:RCVoiceRoomAudioQualityMusic scenario:RCVoiceRoomAudioScenarioMusicChatRoom];
    
    // 切到外放 扬声器模式
    [EMOLiveManager.shared speakPhoneOn:YES];
    [self verInitUserSeatStatus];

    [self handleUserIMSuccess];
}

-(void)verInitUserSeatStatus
{
    if (self.roomUserModel.manager == 2)
    {
        if (self.roomInfo)
        {
            EMORCRoomInfoModel *currenM =[EMORCRoomInfoModel new];
            if (!KStringIsNull(self.roomInfo.extra)) {
                currenM =[EMORCRoomInfoModel mj_objectWithKeyValues:[self.roomInfo.extra mj_JSONData]];
            }

            self.roomExtraModel=currenM;
            self.roomDetailModel.wheat_type = self.roomInfo.isFreeEnterSeat;
            if (self.roomExtraModel.showOwnerSeat==0)
            {
                [self userUpperAndLowerWheat:0 isDownSeat:NO];
                self.roomUserModel.wheat=0;
                if (!CheckArrayNull(self.wheatList)) {
                    RCVoiceSeatInfo * hostSeat =self.wheatList.firstObject;
                    [self.bottomView userUpDownWheat:hostSeat SeatStatus:YES];
                }
            }

        }
    }else
    {
        WS(weakSelf);
        [self.wheatList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            RCVoiceSeatInfo * seatInfo =(RCVoiceSeatInfo *)obj;
            if (seatInfo.status==RCSeatStatusUsing)
            {
                NSString * rcUserIdStr =[EMOAPPTool chatUserID:weakSelf.roomUserModel.user_id];
                if ([seatInfo.userId isEqualToString:rcUserIdStr])
                {
                    [weakSelf.bottomView userUpDownWheat:seatInfo SeatStatus:YES];

                    [weakSelf userUpperAndLowerWheat:idx isDownSeat:NO];

                    [EMOLiveManager.shared userEnterSeat:idx suc:^{
                        weakSelf.roomUserModel.wheat=idx;
                    } fail:^{
                        
                    }];
                    *stop=YES;

                }
            }
        }];
    }
}

// 设置IM信息
- (void)handleUserIMSuccess{
    
    // 如果是个人房 且 自己是房主
    if (self.roomDetailModel.room_type == EMORoomUserLiveType && self.roomUserModel.manager == 2) {

        if (self.roomDetailModel.note.length > 0) {
            EMORoomChatModel * chat = EMORoomChatModel.new;
            chat.content = self.roomDetailModel.note;
            chat.opt = @"NOTE";
            [self.chatView addNewMessage:chat];
        }

        EMORoomChatModel * chat = [EMOIMMSGProcess sendGroupCustomMessage:@"JOIN_CHAT" content:@"" groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];
        [self.chatView addNewMessage:chat];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self joinRoomAction];
        });

    }else{
                
        if (self.roomDetailModel.note.length > 0) {
            // 房间公告
            EMORoomChatModel * chat = EMORoomChatModel.new;
            chat.content = self.roomDetailModel.note;
            chat.opt = @"NOTE";
            [self.chatView addNewMessage:chat];
        }
        
        EMORoomChatModel * chat = [EMOIMMSGProcess sendGroupCustomMessage:@"JOIN_CHAT" content:@"" groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];
        [self.chatView addNewMessage:chat];

        dispatch_async(dispatch_get_main_queue(), ^{
            [self joinRoomAction];
        });

    }
    
}

#pragma mark RongYunVoiceDelegate

///房间信息初始化完毕
- (void)ryroomKVDidReady {
    // 如果需要进入房间自动上麦，可在此方法中调用enterSeat
    NSLog(@"房间信息初始化完毕");
    if (self.roomUserModel.manager == 2)
    {
        [self userUpperAndLowerWheat:0 isDownSeat:NO];
        if (!CheckArrayNull(self.wheatList)) {
            RCVoiceSeatInfo * hostSeat =self.wheatList.firstObject;
            [self.bottomView userUpDownWheat:hostSeat SeatStatus:YES];
        }
    }
}
/// 任何房间信息的修改都会触发此回调。
/// /// 第一次加入房间时也会触发回调
- (void)ryroomInfoDidUpdate:(RCVoiceRoomInfo *)roomInfo
{
    NSLog(@"__房间信息的修改___%@",roomInfo.roomName);
    
    self.roomInfo=roomInfo;
    EMORCRoomInfoModel *currenM =[EMORCRoomInfoModel new];
    if (!KStringIsNull(self.roomInfo.extra)) {
        currenM =[EMORCRoomInfoModel mj_objectWithKeyValues:[self.roomInfo.extra mj_JSONData]];
    }

    self.roomExtraModel=currenM;
    self.roomDetailModel.wheat_type = self.roomInfo.isFreeEnterSeat;

    [self.micsView showHostManagerSeat:self.roomExtraModel.showOwnerSeat];

    
    if (!KStringIsNull(self.roomExtraModel.roomName)) {
        
        self.roomDetailModel.room_name = self.roomExtraModel.roomName;
    }
    
    
    if (!KStringIsNull(self.roomExtraModel.note)) {
        
        if (![self.roomDetailModel.note isEqualToString:self.roomExtraModel.note]) {
            
            self.roomDetailModel.note = self.roomExtraModel.note;

//            [EMOIMMSGProcess sendGroupCustomMessage:@"NOTE" content:self.roomExtraModel.note groupID:@"" fromUser:self.roomUserModel toUser:EMOUserInfo.new];
            EMORoomChatModel * chat = EMORoomChatModel.new;
            chat.content = self.roomDetailModel.note;
            chat.opt = @"NOTE";
            [self.chatView addNewMessage:chat];
        }
    }
    
    
    if (!KStringIsNull(self.roomExtraModel.roomCoverImage)) {
        
        self.roomDetailModel.cover_url = self.roomExtraModel.roomCoverImage;
    }
    if (!KStringIsNull(self.roomExtraModel.roomBackgroundImage)) {
        
        self.roomDetailModel.backimg_url = self.roomExtraModel.roomBackgroundImage;
        [self.backgroundImgView emo_AFImage:self.roomDetailModel.backimg_url placehoderImage:@"EMO_room_bg_img"];
    }
    
    self.roomDetailModel.pwd = self.roomExtraModel.password;

    [self.naviView bindHostUserInfo:self.roomHostModel room:self.roomDetailModel user:self.roomUserModel];

    dispatch_async(dispatch_get_main_queue(), ^{
        self.peopleView.hidden =!self.roomInfo.isFreeEnterSeat;
    });
}

/// 房间关闭
- (void)ryroomDidClosed
{
    NSLog(@"___房间关闭____");
    [YBPopupMenu dismissAllPopupMenu];

    dispatch_async(dispatch_get_main_queue(), ^{
        [self dismissViewControllerAnimated:YES completion:^{
            
            [EMOLiveManager.shared closeRoomActionsuc:^{
                
            }];
            
        }];
    });
}
/// 任何麦位的变化都会触发此回调。
- (void)ryseatInfoDidUpdate:(NSArray<RCVoiceSeatInfo *> *)seatInfolist {
    // 保存最新麦位信息，并刷新UI。
    NSLog(@"___麦位的变化____");
    
    self.wheatList=[NSMutableArray arrayWithArray:seatInfolist];

    // 绑定麦位信息
    [self.micsView bindMicsUserDetail:self.wheatList];

    RCVoiceSeatInfo * currentSeat =[self verUserSeatIsUp];
    if (currentSeat)
    {
//        self.roomUserModel.wheat=currentSeat
        [self.bottomView userUpDownWheat:currentSeat SeatStatus:YES];
    }else
    {
        self.roomUserModel.wheat = -1;
        [self.bottomView userUpDownWheat:nil SeatStatus:NO];
    }
}

-(NSMutableArray *)getSeatUserIdList
{
    NSMutableArray * list =[NSMutableArray array];
    for (RCVoiceSeatInfo * seatInfo in self.wheatList)
    {
        if (seatInfo.status==RCSeatStatusUsing)
        {
            [list addObject:KIFISNULL(seatInfo.userId)];
        }

    }
    return list;
}
/// 某个主播上麦回调，包含自己上麦也会触发此回调
/// @param seatIndex 麦位号
/// @param userId 用户Id
- (void)ryuserDidEnterSeat:(NSInteger)seatIndex
                   user:(NSString *)userId
{
    NSLog(@"___某个主播上麦回调，包含自己上麦也会触发此回调____");
    
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:self.roomUserModel.user_id];

    if ([rcUserIdStr isEqualToString:userId])
    {
        RCVoiceSeatInfo *seatInfo = [self getSeatInfoWithWheat:seatIndex];
        [self.bottomView userUpDownWheat:seatInfo SeatStatus:YES];
    }
    NSString * userIdStr =[EMOAPPTool chatToUserID:userId];
    if (![self wheatUserListIsHaveUser:userIdStr.integerValue])
    {
        [self getSeatUserInfo:KIFISNULL(userIdStr)];
    }
    
}

/// 某个主播下麦回调，包含自己下麦也会触发此回调
/// @param seatIndex 麦位号
/// @param userId 用户Id
- (void)ryuserDidLeaveSeat:(NSInteger)seatIndex
                   user:(NSString *)userId
{
    NSLog(@"某个主播下麦回调，包含自己下麦也会触发此回调");
//    NSString * rcUserIdStr =[EMOAPPTool chatUserID:self.roomUserModel.user_id];
//
//    if ([rcUserIdStr isEqualToString:userId])
//    {
//        [self.bottomView userUpDownWheat:nil SeatStatus:NO];
//    }

//    NSString * userIdStr =[EMOAPPTool chatToUserID:userId];
//    if ([self wheatUserListIsHaveUser:userIdStr.integerValue])
//    {
//        [self wheatUserListRemoveOutUser:userIdStr.integerValue];
//    }

}

/// 座位静音状态回调
/// @param index 座位号
/// @param isMute 静音状态
- (void)ryseatDidMute:(NSInteger)index
            isMute:(BOOL)isMute
{
    NSLog(@"座位静音状态回调");
}

/// 座位关闭回调
/// @param index 座位号
/// @param isLock 是否关闭
- (void)ryseatDidLock:(NSInteger)index
            isLock:(BOOL)isLock
{
    NSLog(@"座位关闭回调");
}


/// 观众进房回调
/// @param userId 观众Id
- (void)ryuserDidEnter:(NSString *)userId
{
    NSLog(@"观众进房回调");
    [self getRoomUserListRequest];
}


/// 观众退房回调
/// @param userId 观众Id
- (void)ryuserDidExit:(NSString *)userId
{
    NSLog(@"观众退房回调");
    [self getRoomUserListRequest];

}


/// 用户麦克风状态变化回调
/// @param index 麦位序号
/// @param speaking 是否正在说话
/// @param audioLevel 音量值
- (void)ryseatSpeakingStateChanged:(BOOL)speaking
                         atIndex:(NSInteger)index
                      audioLevel:(NSInteger)level
{
//    NSLog(@"用户麦克风状态变化回调_ speaking__%ld__atIndex_%ld___audioLevel__%ld",speaking,index,level);
    if (level==0)
    {
        return;
    }
    if (index==0)
    {
        [self.micsView playSpeakShowSVGAAction];
    }else
    {
        [self.micsView playSpeakShowSVGAAction:index];
    }

}


/// 收到房间通知
/// @param name 通知的名称
/// @param content 通知的内容
- (void)ryroomNotificationDidReceive:(NSString *)name
                           content:(NSString *)content
{
    NSLog(@"收到房间通知");
}


/// 收到自己被抱上麦的请求
- (void)rypickSeatDidReceiveBy:(NSString *)userId
{
    NSLog(@"收到自己被抱上麦的请求");
    WS(weakSelf);

    RCVoiceSeatInfo * seatInfo =[self getNoPeopleSeat];
    if (seatInfo)
    {
        EMOWheatList *micM =[EMOWheatList new];
        if (!KStringIsNull(seatInfo.extra)) {
            micM =[EMOWheatList mj_objectWithKeyValues:[seatInfo.extra mj_JSONData]];
        }
        [EMOLiveManager.shared userEnterSeat:micM.wheat suc:^{
            weakSelf.roomUserModel.wheat = micM.wheat; // 上麦
            HUD(@"你被抱上麦，快来聊天吧~");
            
            if (weakSelf.roomInfo&&weakSelf.roomInfo.isFreeEnterSeat == 1)
            {
                weakSelf.wheatView.roomUserDetail=weakSelf.roomUserModel;
                [weakSelf updateRequestSeatStatus];
            }
        } fail:^{
            
        }];

    }
}

-(void)updateRequestSeatStatus
{
    WS(weakSelf);
    [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
        NSString * rcUserId =[EMOAPPTool chatUserID:weakSelf.roomUserModel.user_id];
        if ([listArray containsObject:rcUserId])
        {
            [EMOLiveManager.shared userCancelRequestSeatSuccess:^{
                dispatch_async(dispatch_get_main_queue(), ^{
                    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomPeopleViewRefresh,@{});
                    EMO_NOTIFICATION_OBJ(EMORoomRowWheatView.class, EMOActionEventRoomApplyCount, @{});
                });
            }];
        }
    }];


}

/// 收到自己被抱下麦的通知
- (void)rykickSeatDidReceive:(NSUInteger)seatIndex
{
    NSLog(@"收到自己被下麦的通知");
    self.roomUserModel.wheat=-1;
    [self.bottomView userUpDownWheat:nil SeatStatus:NO];

}


/// 发送的排麦请求得到房主或管理员同意
- (void)ryrequestSeatDidAccept
{
    HUD(@"申请通过，已上麦");
    WS(weakSelf);
    
    RCVoiceSeatInfo * seatInfo =[self getNoPeopleSeat];
    if (seatInfo)
    {
        EMOWheatList *micM =[EMOWheatList new];
        if (!KStringIsNull(seatInfo.extra)) {
            micM =[EMOWheatList mj_objectWithKeyValues:[seatInfo.extra mj_JSONData]];
        }
        
        [EMOLiveManager.shared userEnterSeat:micM.wheat suc:^{
            weakSelf.roomUserModel.wheat = micM.wheat; // 上麦
            weakSelf.requestSeatIndex=-1;
        } fail:^{
            
        }];
    }
    [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
        dispatch_async(dispatch_get_main_queue(), ^{
            weakSelf.peopleView.numLab.text = FORMAT(@"%zd人排麦",listArray.count);
        });
    }];

    EMO_NOTIFICATION_OBJ(EMORoomRowWheatView.class, EMOActionEventRoomApplyCount, @{});

    NSLog(@"发送的排麦请求得到房主或管理员同意");
}


/// 发送的排麦请求被房主或管理员拒绝
- (void)ryrequestSeatDidReject
{
    HUD(@"发送的排麦请求被拒绝");

    self.requestSeatIndex=-1;
    NSLog(@"发送的排麦请求被房主或管理员拒绝");
    EMO_NOTIFICATION_OBJ(EMORoomRowWheatView.class, EMOActionEventRoomApplyCount, @{});

}


/// 排麦列表发生变化
- (void)ryrequestSeatListDidChange
{
    NSLog(@"排麦列表发生变化");
    WS(weakSelf);
    [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
        dispatch_async(dispatch_get_main_queue(), ^{
            weakSelf.peopleView.numLab.text = FORMAT(@"%zd人排麦",listArray.count);
        });
    }];
    EMO_NOTIFICATION_OBJ(EMORoomRowWheatView.class, EMOActionEventRoomApplyCount, @{});

}
/// 接受邀请
/// @param invitationId 邀请的Id
/// @param userId 发送邀请的用户
/// @param content 邀请内容，用户可以自定义
- (void)ryinvitationDidReceive:(NSString *)invitationId
                          from:(NSString *)userId
                       content:(NSString *)content
{
    NSLog(@"接受邀请");
}


/// 邀请被接受回调
/// @param invitationId 邀请Id
- (void)ryinvitationDidAccept:(NSString *)invitationId
{
    NSLog(@"");
}


/// 邀请被拒绝回调
/// @param invitationId 邀请Id
- (void)ryinvitationDidReject:(NSString *)invitationId
{
    NSLog(@"");
}


/// 邀请被取消回调
/// @param invitationId 邀请Id
- (void)ryinvitationDidCancel:(NSString *)invitationId
{
    NSLog(@"");
}


/// 用户被踢出房间的回调
/// @param targetId 被踢出房间的用户id
/// @param userId 执行踢某人出房间的用户id
- (void)ryuserDidKickFromRoom:(NSString *)targetId byUserId:(NSString *)userId
{
    NSLog(@"用户被踢出房间的回调");
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:self.roomUserModel.user_id];

    if ([rcUserIdStr isEqualToString:targetId])
    {
        // 执行退房操作
        HUD(@"你已被踢出房间");
//        [self.micsView upWheatAction:self.roomUserModel];

        [self invalidateTimer];

        [self exitRoomAction];
    }

}




#pragma mark SeatPlayer

- (void)joinRoomAction{
    
    if (!self.isShowGift)
    {
        return;
    }

    if (self.roomUserModel.dress_info) {
        
        [self playSeatPlayer:self.roomUserModel];

    }
    
    if (self.roomUserModel.dress_info) {
        [self playJoinPlayer:self.roomUserModel];
    }
    
}

#pragma mark 赠送礼物
// 赠送礼物
- (void)_viewSelect:(EMOGiftModel *)model view:(UIView *)startView num:(NSInteger)num users:(nonnull NSMutableArray *)user giftType:(EMORoomGiftType)type success:(nonnull sendValuesBlock)succ{
        
    NSMutableDictionary *userDic = @{}.mutableCopy;
    for (EMOUserInfo *info in user) {
        NSString *micStr = IntToString(info.wheat);
        NSString *user_id = IntToString(info.user_id);
        [userDic setObject:user_id forKey:micStr];
    }
    
    model.num = num;
    
    NSMutableDictionary *dict = @{
        @"room_id":@(self.roomDetailModel.room_id),
        @"get_ids":[userDic mj_JSONString]
    }.mutableCopy;
    
    if (type == EMORoomGiftBlindBox || model.is_manghe) {
        [dict setValue:@(num) forKey:@"num"];
        [dict setValue:@(model.id) forKey:@"id"];
    }else{
        [dict setValue:@(num) forKey:@"num"];
        [dict setValue:@(model.id) forKey:@"gift_id"];
    }
    
    startView = self.bottomView.giftBtn;
    
    WeakSelf
    [self sendGiftAction:dict giftType:type model:model succ:^(NSDictionary * _Nullable charmDic) {
        
        if (charmDic) {
            
            if (type == EMORoomGiftBlindBox || model.is_manghe) {// 背包/盲盒
                ///盲盒礼物
                EMORoomChatModel *svgaModel = [EMOIMMSGProcess sendGroupGiftMessage:@"MANGHE_GIFT" content:model.animation_url groupID:self.chatGroupID gift:model fromUser:self.roomUserModel toUser:EMOUserInfo.new];
                [weakSelf roomSvgGift:svgaModel];
                
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    
                    NSArray *giftList = [EMOGiftModel mj_objectArrayWithKeyValuesArray:charmDic[@"list"]];
                    
                    for (EMOGiftModel *gift in giftList) {
                        
                        gift.is_manghe = YES;
                        gift.num = gift.number;
                        [weakSelf startAnimationAction:gift view:startView charm:[charmDic[@"charm"] mj_JSONObject]];
                        
                    }
                    
                    [weakSelf.giftMicDic removeAllObjects];
                    
                    succ(YES);

                });

            }else {
                
                [weakSelf startAnimationAction:user gift:model view:startView charm:[charmDic[@"charm"] mj_JSONObject]];

                if (type==EMORoomGiftBox)
                {
                    [weakSelf sendSingleMessageToGiftUser:user giftArr:model num:num];
                }
                succ(YES);

            }
            
        }else{
            succ(NO);
        }

        
    }];
}
// 一键清空背包 赠送礼物
- (void)_viewSelect:(NSMutableArray *)boxArr view:(UIView *)startView users:(NSMutableArray *)user totlaPrice:(NSInteger)totlaPrice giftType:(EMORoomGiftType)type success:(nonnull sendValuesBlock)succ{
    
    EMOUserInfo *info =user.firstObject;
    NSMutableDictionary *dict = @{
        @"room_id":@(self.roomDetailModel.room_id),
        @"receive_uid":IntToString(info.user_id)
    }.mutableCopy;
    
    startView = self.bottomView.giftBtn;
    
    WeakSelf
    [self sendGiftAction:dict succ:^(NSDictionary * _Nullable charmDic) {
        
        if (charmDic) {
                
            for (int i=0; i <boxArr.count ; i++) {
                
                dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(i * 0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
                    EMOGiftModel *model = boxArr[i];
                    model.num = model.number;
                    
                    [weakSelf startAllSendAnimationAction:user gift:boxArr[i] view:startView charm:charmDic];
                });
            }
            [weakSelf sendMessageToGiftUser:IntToString(info.user_id) giftArr:boxArr prirce:totlaPrice content:charmDic[@"text"]];
            succ(YES);
            
        }else{
            succ(NO);
        }

    }];
}
-(void)sendMessageToGiftUser:(NSString *)userId giftArr:(NSArray *)giftArray prirce:(NSInteger)totlaPrice content:(NSString *)text
{
    NSString * giftString =FORMAT(@"给您送出%@\n总计价值：%d\n%d*0.8=%.f",text,totlaPrice,totlaPrice,totlaPrice*.8);

    NSString *targetUserID = FORMAT(@"%@%@", USER.info.im_info.prefix, userId);

    EMGiftRecordMessage * reocrdMessage =[EMGiftRecordMessage messageWithContent:giftString];

    [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:targetUserID content:reocrdMessage pushContent:giftString succ:^(long messageId) {
    }];
}
-(void)sendSingleMessageToGiftUser:(NSArray *)userArr giftArr:(EMOGiftModel *)giftModel num:(NSInteger)num
{
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;
    messageModel.fromUserInfo=userM;

    for (EMOUserInfo * userInfo in userArr)
    {
        NSString * giftString =FORMAT(@"给您送出%@(%d)x%d\n总计价值：%.f\n%d*0.8=%.f",giftModel.name,giftModel.price,num,giftModel.price*num,giftModel.price,giftModel.price*.8);
        NSString *targetUserID = FORMAT(@"%@%d", USER.info.im_info.prefix, userInfo.user_id);
        EMGiftRecordMessage * reocrdMessage =[EMGiftRecordMessage messageWithContent:giftString];
        messageModel.toUserInfo=userInfo;
        reocrdMessage.extra=[messageModel mj_JSONString];

        [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:targetUserID content:reocrdMessage pushContent:giftString succ:^(long messageId) {
        }];
    }
}


-(NSInteger)getUserWheat:(NSInteger)userId
{
    __block NSInteger wheat =0;
    if (userId == self.roomHostModel.user_id&&self.roomExtraModel&&self.roomExtraModel.showOwnerSeat==0)
    {
        wheat =0;
    }else
    {
        NSString * rcUserIdStr =[EMOAPPTool chatUserID:userId];

        [self.wheatList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            RCVoiceSeatInfo * seatInfo =(RCVoiceSeatInfo *)obj;

            if ([seatInfo.userId isEqualToString:rcUserIdStr])
            {
                wheat =idx;
                *stop=YES;
            }
        }];
    }
    return wheat;
}

///发送
- (void)startAllSendAnimationAction:(NSMutableArray *)users gift:(EMOGiftModel *)gift view:(UIView *)startView charm:(NSDictionary *)charmDict {
   
   NSMutableArray *receivers = [[NSMutableArray alloc] init];
   
   for (EMOUserInfo *info in users) {
       
       // 静态礼物动画
       [self giftAnimation:info view:startView gift:gift];
       
       NSDictionary * dict =charmDict[@"charm"];
       NSArray * keyArr = dict.allKeys;
       
       NSString *charmStr = FORMAT(@"%zd",info.charm);
       
       for (NSString * keyStr in keyArr) {
           
           if ([self wheatUserListIsHaveUser:keyStr.integerValue]) {
               
               charmStr = dict[keyStr];
               
               [self updateWheatUserCharmInfoWith:keyStr.integerValue charmNum:charmStr.integerValue];
           }
       }
       
       // 收礼用户魅力值更新
       if ([keyArr containsObject:FORMAT(@"%ld", info.user_id)]) {
           info.charm = [dict[FORMAT(@"%ld", info.user_id)] integerValue];
       }
               
       // 收礼用户数组
       [receivers addObject:info];
                       
       // 送礼用户消息
       EMORoomChatModel *chatModel = [EMORoomChatModel new];
       chatModel.toUserInfo = info;
       chatModel.fromUserInfo = self.roomUserModel;
       chatModel.content = charmStr;
       chatModel.giftInfo = gift;
       chatModel.opt = @"GIFT";
       
       // 送礼用户新增公屏消息
       [self.chatView addNewMessage:chatModel];
       [EMOIMMSGProcess sendGroupGiftMessage:@"GIFT" content:charmStr groupID:self.chatGroupID gift:gift fromUser:self.roomUserModel toUser:info];

       // SVGA动画
       [self roomSvgGift:chatModel];

       // 全服礼物
       if (gift.type == 1) {
           EMORoomChatModel * chat = EMORoomChatModel.new;
           chat.toUserInfo = info;
           chat.fromUserInfo = self.roomUserModel;
           chat.content = @"";
           chat.giftInfo = gift;
           chat.roomInfo = self.roomDetailModel;
           chat.opt = @"FULL_SERVICE_SMALL_GIFT";
           
           dispatch_async(dispatch_get_main_queue(), ^{
               [EMOAnimationManager.shared fullServiceGift:chat];
           });
           [EMOIMMSGProcess sendRoomFullGiftMessageRoomInfo:self.roomDetailModel gift:gift fromUserInfo:self.roomUserModel receivers:receivers toUserInfo:info];

       }
       
       dispatch_async(dispatch_get_main_queue(), ^{
           if (info.user_id == self.roomHostModel.user_id) {
               
               self.roomHostModel.charm = info.charm;
               
               if (info.user_id == self.roomUserModel.user_id) {
                   
                   self.roomUserModel.charm = info.charm;
               }
               
               [self.micsView bindRoomHostUserDetail:self.roomHostModel];
           }

           self.micsView.wheatUserArray = self.wheatUserList.mutableCopy;
           
           [self.micsView bindMicsUserDetail:self.wheatList];
       });
   }
   
   
//   [EMOIMMSGProcess sendRoomGiftMessageContent:@"" groupID:self.chatGroupID giftInfo:gift fromUserInfo:self.roomUserModel receivers:receivers];
//   
//   if (gift.type == 1) {
//
//       [EMOIMMSGProcess sendRoomFullGiftMessageRoomInfo:self.roomDetailModel gift:gift fromUserInfo:self.roomUserModel receivers:receivers];
//   }
}

///发送
- (void)startAnimationAction:(NSMutableArray *)users gift:(EMOGiftModel *)gift view:(UIView *)startView charm:(NSDictionary *)charmDict{
   
   NSMutableArray *receivers = [[NSMutableArray alloc] init];
   
   for (EMOUserInfo *info in users) {
       
       // 静态礼物动画
       [self giftAnimation:info view:startView gift:gift];
       
       NSArray * keyArr = charmDict.allKeys;
       
       NSString *charmStr = FORMAT(@"%zd",info.charm);
       
       for (NSString * keyStr in keyArr) {
           
           if ([self wheatUserListIsHaveUser:keyStr.integerValue]) {
               
               charmStr = charmDict[keyStr];
               
               [self updateWheatUserCharmInfoWith:keyStr.integerValue charmNum:charmStr.integerValue];
           }
       }
       
       // 收礼用户魅力值更新
       if ([keyArr containsObject:FORMAT(@"%ld", info.user_id)]) {
           info.charm = [charmDict[FORMAT(@"%ld", info.user_id)] integerValue];
       }
               
       // 收礼用户数组
       [receivers addObject:info];
                       
       // 送礼用户消息
       EMORoomChatModel *chatModel = [EMORoomChatModel new];
       chatModel.toUserInfo = info;
       chatModel.fromUserInfo = self.roomUserModel;
       chatModel.content = charmStr;
       chatModel.giftInfo = gift;
       chatModel.opt = @"GIFT";
       
       // 送礼用户新增公屏消息
       [self.chatView addNewMessage:chatModel];
       
       [EMOIMMSGProcess sendGroupGiftMessage:@"GIFT" content:charmStr groupID:self.chatGroupID gift:gift fromUser:self.roomUserModel toUser:info];
//       [EMOIMMSGProcess sendRoomGiftMessageContent:@"" groupID:self.chatGroupID giftInfo:gift fromUserInfo:self.roomUserModel receivers:receivers];

       // SVGA动画
       [self roomSvgGift:chatModel];

       // 全服礼物
       if (gift.type == 1) {
           EMORoomChatModel * chat = EMORoomChatModel.new;
           chat.toUserInfo = info;
           chat.fromUserInfo = self.roomUserModel;
           chat.content = @"";
           chat.giftInfo = gift;
           chat.roomInfo = self.roomDetailModel;
           chat.opt = @"FULL_SERVICE_SMALL_GIFT";
           
           dispatch_async(dispatch_get_main_queue(), ^{
               [EMOAnimationManager.shared fullServiceGift:chat];
           });
           [EMOIMMSGProcess sendRoomFullGiftMessageRoomInfo:self.roomDetailModel gift:gift fromUserInfo:self.roomUserModel receivers:receivers toUserInfo:info];

       }
       
       dispatch_async(dispatch_get_main_queue(), ^{
           if (info.user_id == self.roomHostModel.user_id) {
               
               self.roomHostModel.charm = info.charm;
               
               if (info.user_id == self.roomUserModel.user_id) {
                   
                   self.roomUserModel.charm = info.charm;
               }
               
               [self.micsView bindRoomHostUserDetail:self.roomHostModel];
           }

           self.micsView.wheatUserArray = self.wheatUserList.mutableCopy;
           
           [self.micsView bindMicsUserDetail:self.wheatList];
       });
   }
   
   
//   [EMOIMMSGProcess sendRoomGiftMessageContent:@"" groupID:self.chatGroupID giftInfo:gift fromUserInfo:self.roomUserModel receivers:receivers];
//
//   if (gift.type == 1) {
//
//       [EMOIMMSGProcess sendRoomFullGiftMessageRoomInfo:self.roomDetailModel gift:gift fromUserInfo:self.roomUserModel receivers:receivers];
//   }
}



///本地礼物动画
- (void)giftAnimation:(EMOUserInfo *)info view:(UIView *)startView gift:(EMOGiftModel *)gift{
    
    
    if (gift.is_manghe) {
        
        [self.giftMicDic removeAllObjects];

        [self giftAnimation:startView gift:gift succ:^(NSDictionary * _Nullable charmDic) {
            
        }];
                
        return;
    }
    
    CGRect startRect = [startView convertRect:startView.bounds toView:self.view];
    UIView *view;
    
    if (info.user_id == self.roomHostModel.user_id)
    {
        if (self.roomExtraModel&&self.roomExtraModel.showOwnerSeat==0)
        {
            view = self.micsView.managerMicView.avatarView;
        }else
        {
            if (info.wheat>0) {
                EMORoomUserMicView *micView = self.micsView.dataArr[info.wheat];
                view = micView.avatarView;
            }else
            {
                return;
            }
        }
    }else{
        if (info.wheat>0) {
            EMORoomUserMicView *micView = self.micsView.dataArr[info.wheat];
            view = micView.avatarView;
        }else
        {
            return;
        }
    }
    
    CGRect endRect = [view convertRect:view.bounds toView:self.view];
    
    startRect = FRAME(startRect.origin.x, startRect.origin.y, endRect.size.width, endRect.size.height);
    
    CGPoint startPoint = POINT(startRect.origin.x + (startRect.size.width/2), startRect.origin.y + (startRect.size.height/2));

    [EMOGiftAnimation animationGiftWithFromRect:startRect startPoint:startPoint toRect:endRect giftBean:gift micUser:info superView:self.view];

}
// 盲盒礼物
- (void)startAnimationAction:(EMOGiftModel *)gift view:(UIView *)startView charm:(NSDictionary *)charmDict {
            
    NSString *charmStr = @"";
    if ([charmDict objectForKey:IntToString(gift.way)]) {
        charmStr = charmDict[IntToString(gift.way)];

        if (gift.way == 0) {
            [self.micsView changeWheatCharm:charmStr];
        }else{
            [self.micsView changeWheatCharm:charmStr wheat:gift.way];
        }
        
    }
    
    EMOUserInfo *toUserInfo;
    if (gift.way == 0) {
        
        toUserInfo = self.roomHostModel;
        
    }else if (gift.way > 0){
        
        EMORoomUserMicView *micView = self.micsView.dataArr[gift.way-1];
        toUserInfo = micView.micModel.user_info;
        
    }
    
    WeakSelf
    [self giftAnimation:startView gift:gift succ:^(NSDictionary * _Nullable charmDic) {
        
        ;
        

        EMORoomChatModel *model = [EMOIMMSGProcess sendGroupGiftMessage:@"GIFT" content:charmStr groupID:weakSelf.chatGroupID gift:gift fromUser:weakSelf.roomUserModel toUser:toUserInfo];

        [self.chatView addNewMessage:model];

        [weakSelf roomSvgGift:model];
        
    }];

}
///盲盒礼物动画
- (void)giftAnimation:(UIView *)startView gift:(EMOGiftModel *)gift succ:(charmValuesBlock)succ{
    
    if (gift.way > 8) {
        return;
    }
    
    CGRect startRect = [startView convertRect:startView.bounds toView:self.view];
    UIView *view;
    
    if (gift.way == 0) {
        view = self.micsView.managerMicView.avatarView;
    }else{
        EMORoomUserMicView *micView = self.micsView.dataArr[gift.way-1];
        view = micView.avatarView;
    }
    
    CGRect endRect = [view convertRect:view.bounds toView:self.view];
    
    startRect = FRAME(startRect.origin.x, startRect.origin.y, endRect.size.width, endRect.size.height);
    
    CGPoint startPoint = POINT(startRect.origin.x + (startRect.size.width/2), startRect.origin.y + (startRect.size.height/2));

    EMOUserInfo *toUserInfo;
    if (gift.way == 0) {
        
        toUserInfo = self.roomHostModel;
        
    }else if (gift.way > 1){
        
        EMORoomUserMicView *micView = self.micsView.dataArr[gift.way-1];
        toUserInfo = micView.micModel.user_info;
        
    }
    
    if ([self.giftMicDic objectForKey:IntToString(gift.way)]) {
        
        CGFloat times = [[self.giftMicDic objectForKey:IntToString(gift.way)] integerValue] * 0.3;
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(times * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            
            [EMOGiftAnimation animationGiftWithFromRect:startRect startPoint:startPoint toRect:endRect giftBean:gift micUser:toUserInfo superView:self.view];

            if (succ) {
                succ(@{});
            }
        });
        
        NSInteger count = [[self.giftMicDic objectForKey:IntToString(gift.way)] integerValue] + 1;
        [self.giftMicDic setValue:IntToString(count) forKey:IntToString(gift.way)];
        
    }else{
        
        [EMOGiftAnimation animationGiftWithFromRect:startRect startPoint:startPoint toRect:endRect giftBean:gift micUser:toUserInfo superView:self.view];
        
        [self.giftMicDic setValue:@"1" forKey:IntToString(gift.way)];
             
        if (succ) {
            succ(@{});
        }
    }
    
    
}


-(RCVoiceSeatInfo *)verUserSeatIsUp
{
    __block RCVoiceSeatInfo * wheat;
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:self.roomUserModel.user_id];

    WS(weakSelf);
    [self.wheatList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        RCVoiceSeatInfo * seat =(RCVoiceSeatInfo *)obj;
        if ([rcUserIdStr isEqualToString:seat.userId])
        {
            wheat=seat;
            weakSelf.roomUserModel.wheat=idx;
            *stop=YES;
        }
    }];
    return wheat;
}
-(RCVoiceSeatInfo *)getUserSeatWithUserId:(NSInteger)userId
{
    __block RCVoiceSeatInfo * wheat;
    NSString * rcUserIdStr =[EMOAPPTool chatUserID:userId];

    [self.wheatList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        RCVoiceSeatInfo * seat =(RCVoiceSeatInfo *)obj;
        if ([rcUserIdStr isEqualToString:seat.userId])
        {
            wheat=seat;
            
            *stop=YES;
        }
    }];
    return wheat;
}
-(RCVoiceSeatInfo *)getNoPeopleSeat
{
    __block RCVoiceSeatInfo * wheat;

    [self.wheatList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        RCVoiceSeatInfo * seat =(RCVoiceSeatInfo *)obj;
        if (idx!=0&&seat.status==RCSeatStatusEmpty)
        {
            wheat=seat;
            *stop=YES;
        }
    }];
    return wheat;
}
/// 根据麦位序号获取当前麦位信息
-(RCVoiceSeatInfo *)getSeatInfoWithWheat:(NSInteger)wheat
{
    RCVoiceSeatInfo * seatInfo;
    if (!CheckArrayNull(self.wheatList)&&wheat<self.wheatList.count) {
        seatInfo=self.wheatList[wheat];
    }
    return seatInfo;
}



@end
