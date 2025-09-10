//
//  EMOLiveViewController+EMORequest.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/27.
//

#import "EMOLiveViewController+EMORequest.h"
#import "EMOReportController.h"
#import "EMOLiveRoomUserManagerPopView.h"

#import "EMOLiveRoomUserCardPopView.h"

#import "EMOLiveRoomUserManagerChildView.h"


@implementation EMOLiveViewController (EMORequest)

- (void)getRoomDetailRequest:(dispatch_block_t)succ{
    
    WS(weakSelf);
    [EMOHUDManager.shareInstance show];
    [EMONetWork emo_get:api_room_detail param:@{@"room_id":EMOLiveManager.shared.roomIdStr} succ:^(EMOResponse * _Nonnull response) {
        [EMOHUDManager.shareInstance hide];

        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            weakSelf.roomDetailModel = [EMORoomModel mj_objectWithKeyValues:response.data[@"room_info"]];
            weakSelf.roomHostModel = [EMOUserInfo mj_objectWithKeyValues:response.data[@"host_info"]];
            weakSelf.roomUserModel = [EMOUserInfo mj_objectWithKeyValues:response.data[@"user_info"]];
            
            if (weakSelf.roomUserModel.manager==2&&weakSelf.roomDetailModel.room_type==1)
            {
                
                EMOLiveManager.shared.isHost=YES;
            }else
            {
                EMOLiveManager.shared.isHost=NO;
            }
            
            [weakSelf.wheatList enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                RCVoiceSeatInfo * seatInfo =(RCVoiceSeatInfo *)obj;
                EMOWheatList *micModel =[EMOWheatList new];
                if (!KStringIsNull(seatInfo.extra)) {
                    micModel =[EMOWheatList mj_objectWithKeyValues:[seatInfo.extra mj_JSONData]];
                }
                micModel.wheat=idx;
                seatInfo.extra=[micModel mj_JSONString];
                weakSelf.roomUserModel.wheat=-1;

                NSString * rcUserIdStr =[EMOAPPTool chatUserID:self.roomUserModel.user_id];

                if (seatInfo.status==RCSeatStatusUsing && [seatInfo.userId isEqualToString:rcUserIdStr])
                {
                    weakSelf.roomUserModel.wheat=idx;
                    *stop=YES;
                }

            }];
            
            succ();
        }
    }];
}
///获取麦位用户信息
-(void)getSeatUserInfo:(NSString *)userIds
{
    WS(weakSelf);
    [EMONetWork emo_get:api_room_wheat_user_info param:@{@"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),@"user_id":userIds} succ:^(EMOResponse * _Nonnull response) {
        
        [EMOHUDManager.shareInstance hide];

        if (response.isSucc&&!CheckArrayNull(response.data))
        {
            NSArray * datas= [EMOUserInfo mj_objectArrayWithKeyValuesArray:response.data];
            
            if (CheckArrayNull(weakSelf.wheatUserList))
            {
                [weakSelf.wheatUserList addObjectsFromArray:datas];
            }else
            {
                for (EMOUserInfo * userInfo in datas)
                {
                    if (![weakSelf wheatUserListIsHaveUser:userInfo.user_id]) {
                        
                        [weakSelf.wheatUserList addObject:userInfo];
                    }
                }
            }
        }
        weakSelf.micsView.wheatUserArray=weakSelf.wheatUserList.mutableCopy;
        [weakSelf.micsView bindMicsUserDetail:weakSelf.wheatList];

    }];
}

-(BOOL)wheatUserListIsHaveUser:(NSInteger)userId
{
    BOOL isHave =NO;
    for (EMOUserInfo *userInfo in self.wheatUserList)
    {
        if (userInfo.user_id==userId)
        {
            isHave=YES;
        }
    }
    return isHave;
}
-(void)wheatUserListRemoveOutUser:(NSInteger)userId
{
    for (EMOUserInfo *userInfo in self.wheatUserList)
    {
        if (userInfo.user_id==userId)
        {
            [self.wheatUserList removeObject:userInfo];
            break;
        }
    }
}
-(void)updateWheatUserCharmInfoWith:(NSInteger)userId charmNum:(NSInteger)charm {
    for (EMOUserInfo *userInfo in self.wheatUserList) {
        
        if (userInfo.user_id == userId) {
        
            userInfo.charm = charm;
            
            break;
        }
    }
}

-(EMOUserInfo *)wheatUserListGetUser:(NSInteger)userId
{
    EMOUserInfo * seatUser=nil;
    
    for (EMOUserInfo *userInfo in self.wheatUserList)
    {
        if (userInfo.user_id==userId)
        {
            seatUser=userInfo;
            break;
        }
    }

    return seatUser;
}
/// 获取在线人数
- (void)getRoomUserListRequest{
    WS(weakSelf);
    NSString * rcRoomIdStr =[EMOAPPTool chatRoomId:IntToString(self.roomDetailModel.room_id)];

    [RCChatRoomClient.sharedChatRoomClient getChatRoomInfo:rcRoomIdStr count:5 order:RC_ChatRoom_Member_Desc success:^(RCChatRoomInfo * _Nonnull chatRoomInfo) {
        
        if (!CheckArrayNull(chatRoomInfo.memberInfoArray))
        {
            NSMutableArray * tempArr =[NSMutableArray array];
            for (RCChatRoomMemberInfo * memberInfo in chatRoomInfo.memberInfoArray)
            {
                NSString * userIdStr =[EMOAPPTool chatToUserID:memberInfo.userId];
                [tempArr addObject:userIdStr];
            }
            [EMONetWork emo_get:api_room_chat_apply_list param:@{@"user_id":[tempArr componentsJoinedByString:@","]} succ:^(EMOResponse * _Nonnull response) {
                if (response.isSucc&&!CheckArrayNull(response.data)){

                    NSArray *datas = [EMOUserInfo mj_objectArrayWithKeyValuesArray:response.data];
                      
                    dispatch_async(dispatch_get_main_queue(), ^{
                        
                        [weakSelf.naviView updatePeopleList:datas];
                    });
                }
            }];

        }
    } error:^(RCErrorCode status) {
        
    }];
}
///获取贡献总榜
-(void)requestRoomRankList
{
    WS(weakSelf);

    [EMONetWork emo_get:api_rank_room_list param:@{@"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),@"type":@(4)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)){

            NSArray * datas= [EMORoomRankModel mj_objectArrayWithKeyValuesArray:response.data];
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.naviView updatePeopleList:datas];
            });
        }
    }];
}
///清除房间密码
-(void)clearRoomPassword
{
    NSMutableDictionary *dict = @{}.mutableCopy;
    [dict setValue:@(self.roomDetailModel.room_id) forKey:@"room_id"];

    [dict setValue:@"" forKey:@"pwd"];
    WS(weakSelf);
    [EMONetWork emo_post:api_room_update param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            HUD(@"已清除密码");
            weakSelf.roomDetailModel.pwd = @"";
            [EMOLiveManager.shared reportRoomActionEvent:@"4" UserId:@"" Wheat:@""];

            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomEditAction, @{@"model":weakSelf.roomDetailModel});
        }
    }];

}

#pragma mark 麦位点击
- (void)didSelectMicAction:(RCVoiceSeatInfo *)micModel{
        
    EMOWheatList *micM =[EMOWheatList new];
    if (!KStringIsNull(micModel.extra)) {
        micM =[EMOWheatList mj_objectWithKeyValues:[micModel.extra mj_JSONData]];
    }

    NSString *lockStr = micModel.status==RCSeatStatusLocking? @"解麦" : @"锁麦";
    NSString *charmStr = micM.is_charm_status? @"关闭该麦位打赏统计" : @"开启该麦位打赏统计";
    NSString *timeStr = micM.is_open_time? @"关闭倒计时" : @"倒计时";
    if (micM.is_open_time) {
        NSInteger time = [[NSDate ac_getCurrentTimeStringToMilliSecond] integerValue];
        NSInteger value = micM.time - time;
        if (value > 0) {
            timeStr = @"关闭倒计时";
        }else{
            timeStr = @"倒计时";
        }
    }

    NSString *closeStr = micModel.mute?@"开麦":@"闭麦";
    NSString *managerStr = micM.user_info.manager == 1? @"取消主持" : @"设为主持";
    
    WeakSelf;
    // 有人
    if (micModel.status==1)
    {
        NSString * userIdStr =[EMOAPPTool chatToUserID:micModel.userId];
        EMOUserInfo * seatUser =[self wheatUserListGetUser:userIdStr.integerValue];
        if (self.roomUserModel.user_id == seatUser.user_id)
        {
            if (self.roomUserModel.manager == 2)
            {
                if (micM.is_charm_status) {
                    [self sheetAction:@[@"查看资料",@"下麦旁听",timeStr,charmStr,@"清除该麦位打赏统计"] user:micM];

                }else
                {
                    [self sheetAction:@[@"查看资料",@"下麦旁听",timeStr,charmStr] user:micM];
                }

            }else if (self.roomUserModel.manager ==1)
            {
                if (micM.is_charm_status)
                {
                    [self sheetAction:@[@"查看资料",@"下麦旁听",timeStr,charmStr,@"清除该麦位打赏统计"] user:micM];

                }else
                {
                    [self sheetAction:@[@"查看资料",@"下麦旁听",timeStr,charmStr] user:micM];

                }
            }
            else
            {
                [self sheetAction:@[@"查看资料",@"下麦旁听"] user:micM];
            }
            
        }else{
            // 不是自己
            
            if (self.roomUserModel.manager == 2)
            {
                if (micM.is_charm_status)
                {
                    [self sheetAction:@[@"查看资料",@"抱下麦",timeStr,lockStr,closeStr,charmStr,@"清除该麦位打赏统计",managerStr,@"踢出房间"] user:micM];
                }else
                {
                    [self sheetAction:@[@"查看资料",@"抱下麦",timeStr,lockStr,closeStr,charmStr,managerStr,@"踢出房间"] user:micM];
                }

            }else if (self.roomUserModel.manager == 1)
            {
                if (seatUser.manager==0)
                {
                    if (micM.is_charm_status)
                    {
                        [self sheetAction:@[@"查看资料",@"抱下麦",timeStr,lockStr,closeStr,charmStr,@"清除该麦位打赏统计",@"踢出房间"] user:micM];
                    }else
                    {
                        [self sheetAction:@[@"查看资料",@"抱下麦",timeStr,lockStr,closeStr,charmStr,@"踢出房间"] user:micM];
                    }
                }else if (seatUser.manager==2)
                {
                    if (micM.is_charm_status)
                    {
                        [self sheetAction:@[@"查看资料",timeStr,charmStr,@"清除该麦位打赏统计"] user:micM];
                    }else
                    {
                        [self sheetAction:@[@"查看资料",timeStr,charmStr] user:micM];
                    }

                }else
                {
                    if (micM.is_charm_status)
                    {
                        [self sheetAction:@[@"查看资料",@"抱下麦",timeStr,charmStr,@"清除该麦位打赏统计"] user:micM];
                    }else
                    {
                        [self sheetAction:@[@"查看资料",@"抱下麦",timeStr,charmStr] user:micM];
                    }
                }
            }else
            {
                [self lookRoomUserCardRequest:seatUser.user_id];
            }
        }
    }else{
        ///麦位无人
        ///邀请上麦

        if (self.roomInfo&&self.roomInfo.isFreeEnterSeat == 1)
        {
            if (self.roomUserModel.manager == 2) { // 如果是房主 则弹出麦位管理权限
                NSMutableArray * titles =@[@"抱人上麦",timeStr,lockStr,closeStr,charmStr].mutableCopy;
                
//                if (micM.is_charm_status)
//                {
//                    [titles addObject:@"清除该麦位打赏统计"];
//                }

                if (self.roomDetailModel.template_type==1&&self.roomInfo&&self.roomExtraModel.showOwnerSeat==1) {
                    [titles insertObject:@"自己上麦" atIndex:0];
                }
                if (micModel.status==RCSeatStatusLocking)
                {
                    [titles removeObject:@"自己上麦"];
                    [titles removeObject:@"抱人上麦"];
                }
                [self sheetAction:titles user:micM];
            }
            
            if (self.roomUserModel.manager == 1) { // 如果是主持 则弹出麦位管理权限
                if (micM.is_charm_status)
                {
                    NSMutableArray * titles =@[@"自己上麦",@"抱人上麦",timeStr,lockStr,closeStr,charmStr].mutableCopy;
                    if (micModel.status==RCSeatStatusLocking)
                    {
                        [titles removeObject:@"自己上麦"];
                        [titles removeObject:@"抱人上麦"];
                    }

                    [self sheetAction:titles user:micM];

                }else
                {
                    NSMutableArray * titles =@[@"自己上麦",@"抱人上麦",timeStr,lockStr,closeStr,charmStr].mutableCopy;
                    if (micModel.status==RCSeatStatusLocking)
                    {
                        [titles removeObject:@"自己上麦"];
                        [titles removeObject:@"抱人上麦"];
                    }

                    [self sheetAction:titles user:micM];
                }
            }

            
            if (self.roomUserModel.manager == 0) { // 如果是普通用户

                if (self.roomUserModel.wheat > 0) {
                    
                    if (micModel.status==RCSeatStatusLocking)
                    {
                        HUD(@"麦位已被锁");
                        return;
                    }

                    [self userUpperAndLowerWheat:micM.wheat isDownSeat:NO];

                    return;
                }
                
                if (micModel.status==RCSeatStatusLocking)
                {
                    HUD(@"麦位已被锁");
                    return;
                }
                    [EMOCommenMethods showAlertTitle:@"提 示" message:@"是否申请上麦" cancelButtonTitle:@"取消" sureButtonTitle:@"申请上麦" cancelBlock:^{ } sureBlock:^{
                                   
                        [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
                            NSString * rcUserId =[EMOAPPTool chatUserID:weakSelf.roomUserModel.user_id];
                            if ([listArray containsObject:rcUserId])
                            {
                                HUD(@"您已在队列中");
                            }else
                            {
                                [weakSelf applyUpWheatRequest:0];
                            }
                        }];

                    }];
                
            }
            return;
        }
        ///自由麦

        if (self.roomUserModel.manager == 2)
        { // 如果是房主 则弹出麦位管理权限
            
            NSMutableArray * titles =@[@"抱人上麦",timeStr,lockStr,closeStr,charmStr].mutableCopy;
            
//            if (micM.is_charm_status)
//            {
//                [titles addObject:@"清除该麦位打赏统计"];
//            }

            if (self.roomDetailModel.template_type==1&&self.roomInfo&&self.roomExtraModel.showOwnerSeat==1) {
                [titles insertObject:@"自己上麦" atIndex:0];
            }
            if (micModel.status==RCSeatStatusLocking)
            {
                [titles removeObject:@"自己上麦"];
            }

            [self sheetAction:titles user:micM];

        }else if (self.roomUserModel.manager == 1)
        {// 如果是主持
                
            NSMutableArray * titles =@[@"自己上麦",@"抱人上麦",timeStr,lockStr,closeStr,charmStr].mutableCopy;

            if (micModel.status==RCSeatStatusLocking)
            {
                [titles removeObject:@"自己上麦"];
            }

            [self sheetAction:titles user:micM];

        }else
        {
            // 如果是普通用户 则直接上麦  或者排麦提示
            if (micModel.status==RCSeatStatusLocking)
            {
                HUD(@"麦位已被锁");
                return;
            }
            [self userUpperAndLowerWheat:micM.wheat isDownSeat:NO];
        }
    }
}
///上下麦
- (void)userUpperAndLowerWheat:(NSInteger)wheat isDownSeat:(BOOL)isDown
{
    
    if (self.isSeatIn)
    {
        return;
    }

    WS(weakSelf);
    self.isSeatIn=YES;

    if (!isDown)
    {
        //上麦
        if (self.roomUserModel.wheat > 0) {
            
            //在麦上 转换座位
            [EMOLiveManager.shared userChangeSeat:wheat suc:^{
                
                [EMOHUDManager.shareInstance hide];
//                weakSelf.roomUserModel.wheat = wheat;
                weakSelf.isSeatIn=NO;

            } fail:^{
                
                [EMOHUDManager.shareInstance hide];
                weakSelf.isSeatIn=NO;
            }];
            
        }else{
            
            [EMOLiveManager.shared userEnterSeat:wheat suc:^{
                weakSelf.isSeatIn=NO;
//                weakSelf.roomUserModel.wheat = wheat; // 上麦
                [EMOHUDManager.shareInstance hide];
            } fail:^{
                weakSelf.isSeatIn=NO;
//                weakSelf.roomUserModel.wheat = -1;
            }];
        }

    }else{
        ///下麦
        [EMOLiveManager.shared userLeaveSeatSuc:^{
            weakSelf.isSeatIn=NO;
            [EMOHUDManager.shareInstance hide];
//            weakSelf.roomUserModel.wheat = -1; // 下麦

        } fail:^{
            weakSelf.isSeatIn=NO;
        }];
    }
}


- (void)collectRoomAction{
    WS(weakSelf);
    [EMONetWork emo_post:api_cancel_room_collect param:@{@"room_id":@(self.roomDetailModel.room_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            HUD(@"已收藏本房间");
            weakSelf.roomUserModel.is_collect = YES;
            
            [weakSelf.naviView collectRoomNotification];
            
            // 刷新本地消息
            [weakSelf collectAction];
        }
    }];
    
}

// 退出房间
- (void)exitRoomAction{

    dispatch_async(dispatch_get_main_queue(), ^{
        [self dismissViewControllerAnimated:YES completion:^{
            [EMOLiveManager.shared closeRoomActionsuc:^{
            }];
        }];
    });
}

// 关闭房间
- (void)closeRoomAction{
    
    WS(weakSelf);
    [EMONetWork emo_post:api_room_sociiaty_close param:@{@"room_id":@(self.roomDetailModel.room_id)} succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc) {
            
            [weakSelf dismissViewControllerAnimated:YES completion:^{
                [EMOLiveManager.shared closeRoomActionsuc:^{
                    
                }];
            }];
        }
    }];
}

//锁麦/开麦（房主或管理）
- (void)lockWheatActionRequest:(EMOWheatList *)list type:(NSInteger)type{

    if (type == 0) {
        [EMOLiveManager.shared managerLockSeat:list.wheat lock:NO suc:^{
            [EMOLiveManager.shared reportRoomActionEvent:@"12" UserId:@"" Wheat:IntToString(list.wheat)];

        }];
        
    }else{
        [EMOLiveManager.shared managerLockSeat:list.wheat lock:YES suc:^{
            [EMOLiveManager.shared reportRoomActionEvent:@"11" UserId:@"" Wheat:IntToString(list.wheat)];
        }];
    }
}

///// 开关公屏聊天
//- (void)screenCloseRequest:(NSInteger)type{
//
//    [EMOHUDManager.shareInstance show];
//
//    NSDictionary *dict = @{
//        @"type":@(type),
//        @"room_id":@(self.roomDetailModel.room_id)
//    };
//    WS(weakSelf);
//    [EMONetWork emo_post:api_room_close_screen param:dict succ:^(EMOResponse * _Nonnull response) {
//        if (response.isSucc) {
//
//            [EMOIMMSGProcess sendGroupCustomMessage:@"CLOSE_SCREEN" content:IntToString(type) groupID:weakSelf.chatGroupID fromUser:weakSelf.roomUserModel toUser:EMOUserInfo.new];
//
//            weakSelf.roomDetailModel.is_close_screen = type;
//
////            [self.moreView screenCloseOrOpen:type];
//        }
//        [EMOHUDManager.shareInstance hide];
//    }];
//
//}

// 抱人上麦
- (void)baoUPMikeRequest:(EMOUserInfo *)user{
    
    WS(weakSelf);

    [EMOLiveManager.shared managerPicUserToSeat:IntToString(user.user_id) suc:^{
        HUD(@"抱上麦成功");
        [EMOLiveManager.shared reportRoomActionEvent:@"9" UserId:IntToString(user.user_id) Wheat:@""];
    }];
}

// 抱人下麦
- (void)baoDownMikeRequest:(EMOUserInfo *)user wheat:(EMOWheatList *)wheat{
    
    [EMOLiveManager.shared managerPicUserLeaveSeat:IntToString(user.user_id) suc:^{
        HUD(@"抱下麦成功");
        [EMOLiveManager.shared reportRoomActionEvent:@"10" UserId:IntToString(user.user_id) Wheat:IntToString(wheat.wheat)];

    }];
}

- (void)clearWheatCharmValue:(EMOWheatList*)wheat{
    
    NSDictionary *dict = @{
        @"user_id":@(wheat.user_info.user_id),
        @"room_id":@(self.roomDetailModel.room_id)
    };
    EMOUserInfo * toUser =wheat.user_info;
    WS(weakSelf);
    [EMONetWork emo_post:api_room_clear_mike param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            [EMOLiveManager.shared reportRoomActionEvent:@"19" UserId:IntToString(wheat.user_info.user_id) Wheat:IntToString(wheat.wheat)];

            if (toUser.user_id==weakSelf.roomUserModel.user_id)
            {
                weakSelf.roomUserModel.charm=0;
            }
            if (toUser.user_id==weakSelf.roomHostModel.user_id)
            {
                weakSelf.roomHostModel.charm=0;
                dispatch_async(dispatch_get_main_queue(), ^{

                    [weakSelf.micsView bindRoomHostUserDetail:weakSelf.roomHostModel];
                });
            }
            
            if ([weakSelf wheatUserListIsHaveUser:toUser.user_id])
            {
                [weakSelf updateWheatUserCharmInfoWith:toUser.user_id charmNum:0];
            }
            
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.micsView.wheatUserArray=weakSelf.wheatUserList.mutableCopy;
                [weakSelf.micsView bindMicsUserDetail:weakSelf.wheatList];
            });

            [EMOIMMSGProcess sendGroupCustomMessage:@"CLEAR_CHARM" content:@"" groupID:weakSelf.chatGroupID fromUser:weakSelf.roomUserModel toUser:toUser];

            
            HUD(@"操作成功");
        }
    }];
    
}


// 关闭魅力值统计
- (void)closeWheatCharmValue:(NSInteger)way{
//    [self.micsView charmChange:NO wheat:way];
    RCVoiceSeatInfo *currenSeat =[self getSeatInfoWithWheat:way];
    EMOWheatList *currenMicM =[EMOWheatList new];
    if (!KStringIsNull(currenSeat.extra)) {
        currenMicM =[EMOWheatList mj_objectWithKeyValues:[currenSeat.extra mj_JSONData]];
    }
    currenMicM.is_charm_status=0;
    ///更新当前麦位信息
    [EMOLiveManager.shared managerUpdteSeatInfo:way extra:[currenMicM mj_JSONString] suc:^{
    }];

}

// 打开魅力值统计
- (void)openWheatCharmValue:(NSInteger)way{
    
//    [self.micsView charmChange:YES wheat:way];
    RCVoiceSeatInfo *currenSeat =[self getSeatInfoWithWheat:way];
    EMOWheatList *currenMicM =[EMOWheatList new];
    if (!KStringIsNull(currenSeat.extra)) {
        currenMicM =[EMOWheatList mj_objectWithKeyValues:[currenSeat.extra mj_JSONData]];
    }
    currenMicM.is_charm_status=1;
    ///更新当前麦位信息
    [EMOLiveManager.shared managerUpdteSeatInfo:way extra:[currenMicM mj_JSONString] suc:^{
    }];

}
///设置倒计时
- (void)settingWheatDownTime:(NSString *)wheat_str time:(NSInteger)time wheat:(NSInteger)wheat{
    
    RCVoiceSeatInfo *currenSeat =[self getSeatInfoWithWheat:wheat];
    EMOWheatList *currenMicM =[EMOWheatList new];
    if (!KStringIsNull(currenSeat.extra)) {
        currenMicM =[EMOWheatList mj_objectWithKeyValues:[currenSeat.extra mj_JSONData]];
    }
    currenMicM.is_open_time=1;
    currenMicM.time=time;
    ///更新当前麦位信息
    [EMOLiveManager.shared managerUpdteSeatInfo:wheat extra:[currenMicM mj_JSONString] suc:^{
        
    }];
    
}

- (void)cancelWheatDownTime:(NSInteger)way{
    
    RCVoiceSeatInfo *currenSeat =[self getSeatInfoWithWheat:way];
    EMOWheatList *currenMicM =[EMOWheatList new];
    if (!KStringIsNull(currenSeat.extra)) {
        currenMicM =[EMOWheatList mj_objectWithKeyValues:[currenSeat.extra mj_JSONData]];
    }
    currenMicM.is_open_time=0;
    currenMicM.time=0;
    ///更新当前麦位信息
    [EMOLiveManager.shared managerUpdteSeatInfo:way extra:[currenMicM mj_JSONString] suc:^{
    }];
    
//    [self.micsView cancelSecondAction:way];

}

/// 发送礼物接口
- (void)sendGiftAction:(NSDictionary *)param giftType:(EMORoomGiftType)type model:(EMOGiftModel *)model succ:(charmValuesBlock)succ{
    
    NSString *apiStr;
    if (type == EMORoomGiftDefault) {
        
        if (model.is_manghe) {
            apiStr = api_manghe_start;
        }else{
            apiStr = api_room_gift_send;
        }
        
    }else if (type == EMORoomGiftBox){
        
        apiStr = api_room_backpack_send;
        
    }else if (type == EMORoomGiftBlindBox){
        
        apiStr = api_manghe_start;
        
    }
    
    [EMONetWork emo_post:apiStr param:param succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            succ( response.data);
            
        }else{
            succ( nil );
        }
    }];
    
}

- (void)sendGiftAction:(NSDictionary *)param succ:(charmValuesBlock)succ{
    
    [EMONetWork emo_post:api_room_backpack_clear param:param succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            succ( response.data);
            
        }else{
            succ( nil );
        }
    }];
    
}

// 申请上麦
- (void)applyUpWheatRequest:(NSInteger)way{
    
    self.requestSeatIndex=way;
    WS(weakSelf);
    [EMOLiveManager.shared userRequestSeatSuccess:^{
        HUD(@"已发起上麦申请");
        [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.peopleView.numLab.text = FORMAT(@"%zd人排队",listArray.count);
            });
        }];

    }];
    
}

// 处理申请上麦
- (void)auditApplyWheatRequest:(NSInteger)user_id{
    
    [EMOLiveManager.shared managerAcceptRequestSeat:IntToString(user_id) Success:^{
        
    }];
//    NSDictionary *dict = @{
//        @"user_id":@(user_id),
//        @"way":@(wheat),
//        @"room_id":@(self.roomDetailModel.room_id),
//        @"type":@"0"
//    };
//    WS(weakSelf);
//    [EMONetWork emo_post:api_room_chat_audit_apply param:dict succ:^(EMOResponse * _Nonnull response) {
//        if (response.isSucc&&!CheckDictNull(response.data)) {
//
//            NSInteger wheat = [response.data[@"wheat"] integerValue];
//            NSDictionary *dict = @{
//                @"wheat":@(wheat),
//                @"user_id":@(user_id)
//            };
//
//            [EMOIMMSGProcess sendGroupCustomMessage:@"HOLD_WHEAT" content:[dict mj_JSONString] groupID:weakSelf.chatGroupID fromUser:weakSelf.roomUserModel toUser:EMOUserInfo.new];
//
//        }
//    }];
    
}

// 查看用户资料卡
- (void)lookRoomUserCardRequest:(NSInteger)user_id{
    
    [EMOHUDManager.shareInstance show];
    WS(weakSelf);
    [EMONetWork emo_get:api_user_look_card param:@{@"user_id":@(user_id)} succ:^(EMOResponse * _Nonnull response) {
        
        [EMOHUDManager.shareInstance hide];

        if (response.isSucc&&!CheckDictNull(response.data))
        {
            EMOUserInfoModel *infoModel = [EMOUserInfoModel mj_objectWithKeyValues:response.data];
            EMOLiveRoomUserCardPopView *operView = [[EMOLiveRoomUserCardPopView alloc]initWithFrame:RootVC.view.bounds UserModel:infoModel MineModel:weakSelf.roomUserModel];

            [EMOCommenMethods.currentVC.view addSubview:operView];
            [operView startAnimation];
        }
        
    }];
    
}

//麦序关闭打开麦克风
- (void)closeOpenChatBarleyRequest:(EMOWheatList *)wheat isClose:(BOOL)isClose{
        
    [EMOLiveManager.shared managerMuteSeat:wheat.wheat mute:isClose];
    if (isClose)
    {
        [EMOLiveManager.shared reportRoomActionEvent:@"7" UserId:@"" Wheat:IntToString(wheat.wheat)];

        HUD(@"该麦位已闭麦");
    }else{
        [EMOLiveManager.shared reportRoomActionEvent:@"8" UserId:@"" Wheat:IntToString(wheat.wheat)];

        HUD(@"该麦位已开麦");
    }
}

//// 设置管理 、取消管理
- (void)settingManagerOrCancel:(EMOUserInfo *)user{

    NSDictionary *dict = @{
        @"room_id":@(self.roomDetailModel.room_id),
        @"user_id":@(user.user_id)
    };

    WS(weakSelf);
    [EMONetWork emo_post:api_room_manager_operate param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            
            NSInteger manager = [response.data[@"is_manager"] integerValue];
            [EMOLiveManager.shared reportRoomActionEvent:manager==1?@"21":@"22" UserId:IntToString(user.user_id) Wheat:@""];

            user.manager = manager;

            if ([weakSelf wheatUserListIsHaveUser:user.user_id])
            {
                for (EMOUserInfo * userInfo in weakSelf.wheatUserList)
                {
                    if (userInfo.user_id==user.user_id) {
                        userInfo.manager=user.manager;
                    }
                }
            }


            [EMOIMMSGProcess sendGroupCustomMessage:@"MANAGER_OPERATE" content:[user mj_JSONString] groupID:weakSelf.roomId fromUser:weakSelf.roomUserModel toUser:user];
            EMO_NOTIFICATION_OBJ(EMOLiveRoomUserManagerChildView.class, EMOActionEventRoomManagerUserUpdate, @{});

            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.micsView.wheatUserArray=weakSelf.wheatUserList.mutableCopy;
                [weakSelf.micsView bindMicsUserDetail:weakSelf.wheatList];
            });

        }
    }];

}

-(void)removeUserOutStatusUserId:(NSInteger)userId
{
    NSDictionary *dict = @{
        
        @"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),
        @"id":@(userId)
    };

    [EMONetWork emo_post:api_room_remove_kickout param:dict succ:^(EMOResponse * _Nonnull response) {
        HUD(@"已解除该用户封禁");
        EMO_NOTIFICATION_OBJ(EMOLiveRoomUserManagerChildView.class, EMOActionEventRoomManagerUserUpdate, @{});
    }];

}
- (void)bannerListRequest{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_room param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            weakSelf.bannerView.listArr = response.data;
        }
    }];
}



//- (void)qiangKouLingRed:(NSDictionary *)dict{
//    WS(weakSelf);
//    [EMONetWork emo_post:api_redpakg_start param:dict succ:^(EMOResponse * _Nonnull response) {
//        if (response.isSucc&&!CheckDictNull(response.data)) {
//
//            EMORedpakeModel *model = [EMORedpakeModel mj_objectWithKeyValues:response.data];
//
//            EMOQiangResultView *view = [[EMOQiangResultView alloc]init];
//            view.model = model;
//            [view  showInView:weakSelf.view];
//
//        }
//    }];
//
//}

//- (void)requestLotteryInfo{
//    [EMONetWork emo_post:api_lottery_info param:@{api_version:@"1001"} succ:^(EMOResponse * _Nonnull response) {
//        if (response.isSucc&&!CheckDictNull(response.data)) {
//
//            NSArray *datas = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"reward_list"]];
//
//            if (datas.count < 13) {
//                return;
//            }
//
//            [USERDEFAULTS setObject:[response mj_keyValues] forKey:EMO_Rotary_Data];
//            [USERDEFAULTS synchronize];
//
//        }
//    }];
//    
//}

- (void)allMicClickRequest:(NSInteger)eid back:(charmValuesBlock)callBack{
    
    NSDictionary *dict = @{
        @"room_id":@(self.roomDetailModel.room_id),
        @"eid":@(eid)
    };
    
    [EMOHUDManager.shareInstance show];
    [EMONetWork emo_post:api_ewm_activity_detail param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            callBack(response.data);
        }
        [EMOHUDManager.shareInstance hide];
    }];
    
}

- (void)sheetAction:(NSArray *)titles user:(EMOWheatList *)list{
    WeakSelf
    EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:titles cancelTitle:@"取消" selectedBlock:^(NSString *title) {
        
        [weakSelf action:title user:list];
        
    } cancelBlock:^{ }];
    optionsView.backgroundColor=FCOLOR(@"#242237");
    optionsView.color=FCOLOR(@"#ffffff");
    [self.view addSubview:optionsView];
    
}
- (void)sheetUserAction:(NSArray *)titles user:(EMOUserInfo *)user{
    
//    EMO_NOTIFICATION_OBJ(EMOLiveRoomUserManagerPopView.class, EMOActionEventRoomManagerCloseManager, @{});

    WeakSelf
    EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:titles cancelTitle:@"取消" selectedBlock:^(NSString *title) {
        
        [weakSelf userAction:title user:user];
        
    } cancelBlock:^{ }];
    optionsView.backgroundColor=FCOLOR(@"#242237");
    optionsView.color=FCOLOR(@"#ffffff");
    [self.view addSubview:optionsView];
    
}

- (void)userAction:(NSString *)title user:(EMOUserInfo *)user
{
    if ([title isEqualToString:@"查看资料"])
    {
        [self lookRoomUserCardRequest:user.user_id];
    }else if ([title isEqualToString:@"抱上麦"])
    {
        RCVoiceSeatInfo * seatInfo =[self getNoPeopleSeat];
        if (seatInfo)
        {
            [self baoUPMikeRequest:user];
        }else
        {
            HUD(@"暂无空位");
        }
    }else if ([title isEqualToString:@"抱下麦"])
    {
        RCVoiceSeatInfo * seatInfo =[self getUserSeatWithUserId:user.user_id];
        if (seatInfo)
        {
            EMOWheatList *micM =[EMOWheatList new];
            if (!KStringIsNull(seatInfo.extra)) {
                micM =[EMOWheatList mj_objectWithKeyValues:[seatInfo.extra mj_JSONData]];
            }
            [self baoDownMikeRequest:user wheat:micM];
        }else
        {
            HUD(@"不在麦上");
        }
    }else if ([title isEqualToString:@"设为主持"]){
        
        [self settingManagerOrCancel:user];
        
    }else if ([title isEqualToString:@"取消主持"]){
        
        [self settingManagerOrCancel:user];
        
    }else if ([title isEqualToString:@"踢出房间"]){
        
        EMOReportController *vc = EMOReportController.new;
        vc.room_id = self.roomDetailModel.room_id;
        vc.user_id = user.user_id;
        vc.userModel = user;
        vc.titleStr = @"踢出房间";
        [self.navigationController pushViewController:vc animated:YES];
    }else if ([title isEqualToString:@"解除封禁"])
    {

        [self removeUserOutStatusUserId:user.op_fjId];
        [EMOLiveManager.shared reportRoomActionEvent:@"20" UserId:IntToString(user.user_id) Wheat:@""];

    }
    
}


- (void)action:(NSString *)title user:(EMOWheatList *)list{
    
    if ([title isEqualToString:@"查看资料"]) {

        [self lookRoomUserCardRequest:list.user_info.user_id];
        
    }else if ([title isEqualToString:@"下麦旁听"]) {

        [self userUpperAndLowerWheat:list.wheat isDownSeat:YES];
        [self.bottomView userUpDownWheat:nil SeatStatus:NO];

        
    }else if ([title isEqualToString:@"抱下麦"]){
        
        [self baoDownMikeRequest:list.user_info wheat:list];
        
    }else if ([title isEqualToString:@"抱人上麦"]){
        
        EMOLiveRoomUserManagerPopView *operView = [[EMOLiveRoomUserManagerPopView alloc]initWithFrame:RootVC.view.bounds userModel:self.roomUserModel];

        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];

//        [self baoUPMikeRequest:list.user_info];

//        self.wheatView.roomUserDetail = self.roomUserModel;
//        self.wheatView.wheat = list.wheat;
//        [self.wheatView startAnimation];
        
    } else if ([title isEqualToString:@"倒计时"]){
        
        [self showChoosePicker:list];
        
    }else if ([title isEqualToString:@"关闭倒计时"]){
        
        [EMOCommenMethods showAlertTitle:@"提 示" message:@"是否关闭倒计时" cancelButtonTitle:@"取消" sureButtonTitle:@"关闭" cancelBlock:^{ } sureBlock:^{
            [self cancelWheatDownTime:list.wheat];
        }];
        
        
    }else if ([title isEqualToString:@"解麦"]){
        
        [self lockWheatActionRequest:list type:0];
        
    }else if ([title isEqualToString:@"锁麦"]){
        
        [self lockWheatActionRequest:list type:1];
        
    }else if ([title isEqualToString:@"开启该麦位打赏统计"]){
        
        [self openWheatCharmValue:list.wheat];
        
    }else if ([title isEqualToString:@"关闭该麦位打赏统计"]){
        
        [self closeWheatCharmValue:list.wheat];
        
    }else if ([title isEqualToString:@"清除该麦位打赏统计"]){
        
        [self clearWheatCharmValue:list];
        
    }else if ([title isEqualToString:@"开麦"]){
        
        [self closeOpenChatBarleyRequest:list isClose:NO];
        
    }else if ([title isEqualToString:@"闭麦"]){
        
        [self closeOpenChatBarleyRequest:list isClose:YES];
        
    }else if ([title isEqualToString:@"自己上麦"]){
        
        [self userUpperAndLowerWheat:list.wheat isDownSeat:NO];

    }else if ([title isEqualToString:@"设为主持"]){
        
        [self settingManagerOrCancel:list.user_info];
        
    }else if ([title isEqualToString:@"取消主持"]){
        
        [self settingManagerOrCancel:list.user_info];
        
    }else if ([title isEqualToString:@"踢出房间"]){
        
        EMOReportController *vc = EMOReportController.new;
        vc.room_id = self.roomDetailModel.room_id;
        vc.user_id = list.user_info.user_id;
        vc.userModel = list.user_info;
        vc.titleStr = @"踢出房间";
        [self.navigationController pushViewController:vc animated:YES];
    }
    
}


- (void)showChoosePicker:(EMOWheatList *)list{
    
    NSArray *titles = @[@"15秒",@"30秒",@"1分钟",@"2分钟",@"3分钟",@"4分钟",@"5分钟",@"6分钟",@"7分钟",@"8分钟",@"9分钟",@"10分钟",@"15分钟",@"20分钟",@"25分钟",@"30分钟"];
    
    BRStringPickerView *picker = [[BRStringPickerView alloc]initWithPickerMode:BRStringPickerComponentSingle];
    picker.dataSourceArr = titles;
    picker.selectIndex = 4;

    
    BRPickerStyle *style = [BRPickerStyle new];

    style.titleBarHeight = 50;
    style.titleBarHeight = 50;
    style.hiddenTitleLine = YES;
    
    style.titleTextColor = UIColor.blackColor;
    style.titleTextFont = PFSCMedium(16);
    
    
    style.cancelTextColor = FCOLOR(@"#3A3A3A");
    style.cancelTextFont = PFSCBold(16);
    style.cancelBtnFrame = FRAME(20, 8, 80, 34);
    
    style.doneColor = UIColor.whiteColor;
    style.doneTextFont = PFSCBold(16);
    style.doneBtnTitle = @"开启";
    style.doneTextColor = FCOLOR(@"#8886FF");
    style.doneCornerRadius = 17;
    style.doneBtnFrame = FRAME(KSCREEN_W-100, 8, 80, 34);
    style.topCornerRadius = 10;
    style.pickerHeight = 180;
    
    style.selectRowTextColor = FCOLOR(@"#000000");
    style.pickerTextColor = RGBS(0x000000, 0.8);
    style.selectRowTextFont = PFSCBold(16);
    style.pickerTextFont = PFSCMedium(12);
    style.separatorColor = UIColor.clearColor;
    picker.pickerStyle = style;

    [picker show];
    
    WeakSelf
    picker.resultModelBlock = ^(BRResultModel * _Nullable resultModel) {
      
        NSInteger second = 0;
        if ([resultModel.value containsString:@"分钟"]) {
            second = [[resultModel.value stringByReplacingOccurrencesOfString:@"分钟" withString:@""] integerValue] * 60;
        }else if ([resultModel.value containsString:@"秒"]){
            second = [[resultModel.value stringByReplacingOccurrencesOfString:@"秒" withString:@""] integerValue];
        }
        
        NSInteger time = [[NSDate ac_getCurrentTimeStringToMilliSecond] integerValue] + second;
        
        NSString *key = IntToString(list.wheat);
        NSString *value = IntToString(second);
        NSDictionary *dict = @{
            key:value
        };
        
        [weakSelf settingWheatDownTime:[dict mj_JSONString] time:time*1000 wheat:list.wheat];
        
    };
    
}

-(void)showWheatView
{
    // 排麦面板
    self.wheatView.roomUserDetail = self.roomUserModel;
    self.wheatView.wheat = 0;
    [self.wheatView startAnimation];

}
@end
