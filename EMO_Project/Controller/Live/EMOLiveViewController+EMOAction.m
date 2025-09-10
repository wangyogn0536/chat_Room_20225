//
//  EMOLiveViewController+EMOAction.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMOLiveViewController+EMOAction.h"

#import "EMOLiveRoomRightEditView.h"
#import "EMOLiveRoomInfoEditView.h"
#import "EMOLiveRoomPasswordPopView.h"
#import "EMOLiveRoomBackImagePopView.h"
#import "EMOLiveRoomUserManagerPopView.h"
#import "EMOLiveRoomUserBankPopView.h"

#import "EMOLiveRoomBottomManageView.h"
#import "EMORoomMusicListPopView.h"

@implementation EMOLiveViewController (EMOAction)

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
//    NSLog(@"收取通知回调___%ld",event);

    
    if (event == EMOActionEventRoomChatText){  // 文字
        
        if (self.roomExtraModel&&self.roomExtraModel.is_close_screen) {
            HUD(@"房主已关闭公屏");
            return;
        }
        
        [self.view addSubview:self.chatInputView];
        [self.chatInputView inputAction:@"" isEmoji:NO];
        
    }else if (event == EMOActionEventRoomChatEmoji){ // 表情
        
        if (self.roomExtraModel&&self.roomExtraModel.is_close_screen) {
            HUD(@"房主已关闭公屏");
            return;
        }
        
        [self.view addSubview:self.chatInputView];
        [self.chatInputView inputAction:@"" isEmoji:YES];
        
    }else if (event == EMOActionEventRoomGifts){
        // 房间礼物按钮点击
        [self.view addSubview:self.giftsView];
        
        self.giftsView.wheatUserArray=self.wheatUserList.mutableCopy;

        self.giftsView.userModel = nil;
        
        [self.giftsView startAnimation];
        
    }else if (event == EMOActionEventRoomUserBank){
        
        // 房间排行
        EMOLiveRoomUserBankPopView *operView = [[EMOLiveRoomUserBankPopView alloc]initWithFrame:RootVC.view.bounds];
        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];

    }else if (event == EMOActionEventRoomEdit){
        // 房间修改
        EMOLiveRoomInfoEditView *operView = [[EMOLiveRoomInfoEditView alloc]initWithFrame:RootVC.view.bounds];
        EMORoomModel * roomModel =[EMORoomModel new];
        roomModel.room_name=self.roomDetailModel.room_name;
        roomModel.cover_url = self.roomDetailModel.cover_url;
        roomModel.note = self.roomDetailModel.note;
        roomModel.room_id = self.roomDetailModel.room_id;
        operView.roomDetailModel = roomModel;
        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];
        
    }else if (event == EMOActionEventRoomEditAction){
        
        EMORoomModel *model = param[@"model"];
                
        if (!self.roomExtraModel) {
            self.roomExtraModel=[EMORCRoomInfoModel new];
        }
        
        if (!self.roomInfo) {
            self.roomInfo = [[RCVoiceRoomInfo alloc] init];
            self.roomInfo.roomName=model.room_name;
            NSInteger maxSeat=10;
            // 设置9个麦位
            if (self.roomDetailModel.room_type==EMORoomTemplateDefault)
            {
                maxSeat=10;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBoss)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBossEmpty)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateTwoTalk)
            {
                maxSeat=2;
            }
            self.roomInfo.seatCount = maxSeat;
        }
        self.roomExtraModel.roomName=model.room_name;
        self.roomExtraModel.note=model.note;
        self.roomExtraModel.roomCoverImage=model.cover_url;
        self.roomExtraModel.roomBackgroundImage=model.backimg_url;
        self.roomExtraModel.password=model.pwd;
        self.roomInfo.extra=[self.roomExtraModel mj_JSONString];

        [EMOLiveManager.shared managerChangeRoomInfo:self.roomInfo suc:^{
            
        }];
        
        self.roomDetailModel.room_name = model.room_name;
        if (!KStringIsNull(model.note))
        {
            if (![self.roomDetailModel.note isEqualToString:model.note])
            {
                self.roomDetailModel.note = model.note;

                EMORoomChatModel * chat = EMORoomChatModel.new;
                chat.content = self.roomDetailModel.note;
                chat.opt = @"NOTE";
                [self.chatView addNewMessage:chat];
            }
        }

        self.roomDetailModel.backimg_url = model.backimg_url;
        self.roomDetailModel.cover_url = model.cover_url;
        self.roomDetailModel.pwd = model.pwd;
        EMOLiveManager.shared.roomAvatar = self.roomDetailModel.cover_url;

        [self.backgroundImgView emo_AFImage:self.roomDetailModel.backimg_url placehoderImage:@"EMO_room_bg_img"];;

        // 绑定导航位置 房主、房间信息
        [self.naviView bindHostUserInfo:self.roomHostModel room:self.roomDetailModel user:self.roomUserModel];

    }else if (event == EMOActionEventRoomEditPwd){
        
        WS(weakSelf);

        if (self.roomDetailModel.pwd.length>1)
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"是否清除房间密码" cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
                [weakSelf clearRoomPassword];
            }];

        }else
        {
            // 房间修改密码
            EMOLiveRoomPasswordPopView *operView = [[EMOLiveRoomPasswordPopView alloc]initWithFrame:RootVC.view.bounds edit:YES];
            operView.roomDetailModel = self.roomDetailModel;
            [EMOCommenMethods.currentVC.view addSubview:operView];
            [operView startAnimation];

        }
    }else if (event == EMOActionEventRoomEditBackImg){
        // 房间修改背景图
        WS(weakSelf);
        EMOLiveRoomBackImagePopView *operView = [[EMOLiveRoomBackImagePopView alloc]initWithFrame:RootVC.view.bounds];
        operView.roomDetailModel = self.roomDetailModel;

        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];


    }else if (event == EMOActionEventRoomManager){
        
        // 房间管理
        EMOLiveRoomUserManagerPopView *operView = [[EMOLiveRoomUserManagerPopView alloc]initWithFrame:RootVC.view.bounds userModel:self.roomUserModel];

        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];

//        EMORoomManagerVC *vc = [NSClassFromString(@"EMORoomManagerVC") new];
//        vc.manager = self.roomUserModel.manager;
//        vc.hostInfo = self.roomUserModel;
//        [self.navigationController pushViewController:vc animated:YES];
        
    }else if (event == EMOActionEventRoomShare){
        // 房间分享
        [self.shareView startAnimation];
        
    }else if (event == EMOActionEventRoomPackUp){
        // 房间收起
        [EMOLiveManager.shared narrowRoomAction];
        
    }else if (event == EMOActionEventRoomExit){
        
        if (self.roomUserModel.user_id!=self.roomHostModel.user_id)///不是房主
        {
            // 退出房间
            [self invalidateTimer];
            [self exitRoomAction];
        }else
        {
            if (self.roomDetailModel.room_type == EMORoomUserLiveType) {
                [self closeRoomAction];
            }else{
                [self exitRoomAction];
            }
        }
        
    }else if (event == EMOActionEventRoomClose){
        
        // 关闭房间
        WS(weakSelf);
        [EMOCommenMethods showAlertTitle:@"提 示" message:@"关闭房间后将会解散此房间 列表中不再展示" cancelButtonTitle:@"取消" sureButtonTitle:@"确认关闭" cancelBlock:^{ } sureBlock:^{
            
            [weakSelf invalidateTimer];
                                
            [weakSelf closeRoomAction];

        }];
                
    }else if (event == EMOActionEventRoomWheatMic){
        
        // 排麦面板
        self.wheatView.roomUserDetail = self.roomUserModel;
        self.wheatView.wheat = 0;
        [self.wheatView startAnimation];
        
    }else if (event == EMOActionEventRoomMore){

        EMOLiveRoomBottomManageView *operView = [[EMOLiveRoomBottomManageView alloc]initWithFrame:RootVC.view.bounds isHost:self.roomUserModel.manager==2?YES:NO roomTemplateType:self.roomDetailModel.template_type];
        operView.roomModel= self.roomDetailModel;
        operView.roomInfo= self.roomInfo;
        
        operView.rcRoomModel= self.roomExtraModel;

        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];

    }else if (event==EMOActionEventRoomMenu)
    {
        ///菜单
        EMOLiveRoomRightEditView *operView = [[EMOLiveRoomRightEditView alloc]initWithFrame:RootVC.view.bounds];
        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];

    }else if (event == EMOActionEventRoomChatList){
        // 聊天列表
        [self.chatListView startAnimation];
        
    }else if (event == EMOActionEventRoomAgoraRtcVolume){ // 麦上用户说话声音回调
        NSInteger uid = [param[@"uid"] integerValue];
        
        if (uid == 0) {
            
            if (self.roomUserModel.manager == 2) {
                [self.micsView playSpeakShowSVGAAction];
            }else{
                [self.micsView playSpeakShowSVGAAction:self.roomUserModel.user_id];
            }
            
        }else{
            
            if (uid == self.roomHostModel.user_id) {
                [self.micsView playSpeakShowSVGAAction];
            }else{
                [self.micsView playSpeakShowSVGAAction:uid];
            }
        }
        
    }
    else if (event == EMOActionEventRoomMicAction){
        
        // 麦位点击
        
        RCVoiceSeatInfo *micModel = param[@"micModel"];
        
        [self didSelectMicAction:micModel];
        
    }else if (event == EMOActionEventRoomChatSend){
        
        // 消息发送
        EMORoomChatModel *model = [EMOIMMSGProcess sendGroupTextMessage:@"TEXT_MSG" content:param[@"title"] groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];
        
        [self.chatView addNewMessage:model];
        
    }else if (event == EMOActionEventRoomChatATSend){
        // 消息发送
        EMORoomChatModel *model = [EMOIMMSGProcess sendGroupTextAtContent:param[@"title"] groupID:self.chatGroupID fromUser:self.roomUserModel users:param[@"at"]];
        [self.chatView addNewMessage:model];
        
    }else if (event == EMOActionEventRoomChatSendGif){
        //发送表情gif
        if (EMOAPPTool.shared.isGifAnimation) {
            HUD(@"操作过快，请重试！");
            return;
        }
        
        BOOL is_game = [param[@"is_game"] boolValue];
        EMORoomChatModel *model;
        
        if (!is_game) {
            
            model = [EMOIMMSGProcess sendGroupCustomMessage:@"CUSTOM_FACE_MSG" content:param[@"gifUrl"] groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];
            [self.chatView addNewMessage:model];

        }else{
            
            model = [EMOIMMSGProcess sendGroupCustomMessage:@"CUSTOM_GAME_FACE_MSG" content:[param mj_JSONString] groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];
            
        }
        

        if (self.roomUserModel.wheat > 0) {
            
            [self.micsView mikeGifShowAction:self.roomUserModel result:param];
            
        }else if (self.roomHostModel.user_id == USER.info.user_id){
            
            [self.micsView mikeGifShowAction:param];

        }else{
            
            if (is_game) {
                
                model.content = param[@"resultUrl"];
                [self.chatView addNewMessage:model];

            }
            
        }

    }else if (event == EMOActionEventRoomChatGameGif){
        
        EMORoomChatModel *model = EMORoomChatModel.new;
        NSDictionary *resultDic = param[@"result"];
        
        model.fromUserInfo = param[@"model"];
        model.content = resultDic[@"resultUrl"];
        model.opt = @"CUSTOM_GAME_FACE_MSG";
        
        [self.chatView addNewMessage:model];
        
    } else if (event == EMOActionEventRoomCollectRoom){ // 收藏房间
        
        [self collectRoomAction];
        
    }else if (event == EMOActionEventGroupMessage){ // 群消息
        EMORoomChatModel *model = param[@"model"];
        
        if ([param[@"groupID"] isEqualToString:USER.info.im_config.group_id]) { //大群

            [self.chatView addNewMessage:model];

        } else if ([param[@"groupID"] isEqualToString:IntToString(self.roomDetailModel.room_id)]) {
            if (model.imType == ROOM_HEAT_UPDATE) {
                NSInteger heat = [model.content integerValue];
                [self.naviView updateHeatValue:heat];
            }else{
                [self messageDidReceive:param[@"msg"]];
            }
        }
        
    }else if (event == EMOActionEventRoomHostSeat){
                
        if (!self.roomExtraModel) {
            self.roomExtraModel=[EMORCRoomInfoModel new];
        }
        self.roomExtraModel.showOwnerSeat=!self.roomExtraModel.showOwnerSeat;
        
        if (!self.roomInfo) {
            self.roomInfo = [[RCVoiceRoomInfo alloc] init];
            self.roomInfo.roomName=self.roomDetailModel.room_name;
            NSInteger maxSeat=10;
            // 设置9个麦位
            if (self.roomDetailModel.room_type==EMORoomTemplateDefault)
            {
                maxSeat=10;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBoss)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBossEmpty)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateTwoTalk)
            {
                maxSeat=2;
            }
            self.roomInfo.seatCount = maxSeat;

        }
        self.roomInfo.extra=[self.roomExtraModel mj_JSONString];

        [EMOLiveManager.shared managerChangeRoomInfo:self.roomInfo suc:^{
            
        }];
        
        [self.micsView showHostManagerSeat:self.roomExtraModel.showOwnerSeat];
        if (self.roomExtraModel.showOwnerSeat==1)
        {
            [self userUpperAndLowerWheat:0 isDownSeat:YES];
        }else
        {
            [self userUpperAndLowerWheat:0 isDownSeat:NO];
        }

    }else if (event == EMOActionEventRoomScreenClose){
            
        if (!self.roomExtraModel) {
            self.roomExtraModel=[EMORCRoomInfoModel new];
        }
        self.roomExtraModel.is_close_screen = !self.roomExtraModel.is_close_screen;
        
        if (!self.roomInfo) {
            self.roomInfo = [[RCVoiceRoomInfo alloc] init];
            self.roomInfo.roomName=self.roomDetailModel.room_name;
            NSInteger maxSeat=10;
            // 设置9个麦位
            if (self.roomDetailModel.room_type==EMORoomTemplateDefault)
            {
                maxSeat=10;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBoss)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBossEmpty)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateTwoTalk)
            {
                maxSeat=2;
            }
            self.roomInfo.seatCount = maxSeat;

        }
        self.roomInfo.extra=[self.roomExtraModel mj_JSONString];

        [EMOLiveManager.shared managerChangeRoomInfo:self.roomInfo suc:^{
            
        }];
        
        if (self.roomExtraModel.is_close_screen==1)
        {
            [self.chatView closeScreenChat];
            [EMOLiveManager.shared reportRoomActionEvent:@"5" UserId:@"" Wheat:@""];

        }else
        {
            [EMOLiveManager.shared reportRoomActionEvent:@"6" UserId:@"" Wheat:@""];
        }
        [EMOIMMSGProcess sendGroupCustomMessage:@"CLOSE_SCREEN" content:IntToString(self.roomExtraModel.is_close_screen) groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];

        
    }else if (event == EMOActionEventRoomWheatType){
        
        if (!self.roomInfo) {
            self.roomInfo = [[RCVoiceRoomInfo alloc] init];
            self.roomInfo.roomName=self.roomDetailModel.room_name;
            NSInteger maxSeat=10;
            // 设置麦位
            if (self.roomDetailModel.room_type==EMORoomTemplateDefault)
            {
                maxSeat=10;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBoss)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateBossEmpty)
            {
                maxSeat=5;
            }else if (self.roomDetailModel.room_type==EMORoomTemplateTwoTalk)
            {
                maxSeat=2;
            }
            self.roomInfo.seatCount = maxSeat;
        }
        self.roomInfo.isFreeEnterSeat=!self.roomInfo.isFreeEnterSeat;
        
        [EMOLiveManager.shared reportRoomActionEvent:self.roomInfo.isFreeEnterSeat?@"16":@"15" UserId:@"" Wheat:@""];

        [EMOLiveManager.shared managerChangeRoomInfo:self.roomInfo suc:^{
            
        }];

    }else if (event == EMOActionEventRoomCharmValue){
        // 魅力值统计
        BOOL charm = [param[@"charm"] boolValue];

        if (charm) {
            [self openWheatCharmValue:9];
            self.roomDetailModel.charm_status = YES;
        }else{
            [self closeWheatCharmValue:9];
            self.roomDetailModel.charm_status = NO;
        }
                
        [self.micsView charmChange:charm];
                        
    }else if (event == EMOActionEventRoomWelcome){
        
        EMORoomChatModel *model = param[@"model"];

        NSString *content = FORMAT(@"欢迎 %@",model.fromUserInfo.nickname);
        EMORoomChatModel *chat = [EMOIMMSGProcess sendGroupCustomMessage:@"TEXT_MSG" content:content groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];
        [self.chatView addNewMessage:chat];
        
    }else if (event == EMOActionEventRoomApplyWheat){
        
        NSInteger user_id = [param[@"user_id"] integerValue];

        [self auditApplyWheatRequest:user_id];
        
    }else if (event == EMOActionEventRoomPeopleViewRefresh){
        WS(weakSelf);
        [EMOLiveManager.shared managerGetRequestSeatUserIds:^(NSArray * _Nonnull listArray) {
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.peopleView.numLab.text = FORMAT(@"%zd人排队",listArray.count);
            });
        }];

    }else if (event == EMOActionEventRoomLookUserDetail){
        
        NSInteger userId = [param[@"userId"] integerValue];

        [self lookRoomUserCardRequest:userId];
        
    }else if (event == EMOActionEventRoomLookHostDetail){
        
        // 房主麦位点击
        RCVoiceSeatInfo *micModel = param[@"micModel"];
        EMOWheatList *micM =[EMOWheatList new];
        if (!KStringIsNull(micModel.extra)) {
            micM =[EMOWheatList mj_objectWithKeyValues:[micModel.extra mj_JSONData]];
        }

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

        micM.user_info=self.roomHostModel;
        NSString *charmStr = micM.is_charm_status? @"关闭该麦位打赏统计" : @"开启该麦位打赏统计";

        if (self.roomUserModel.manager==2)
        {
            if (micM.is_charm_status)
            {
                [self sheetAction:@[@"查看资料",timeStr,charmStr,@"清除该麦位打赏统计"] user:micM];
            }else
            {
                [self sheetAction:@[@"查看资料",timeStr,charmStr] user:micM];
            }
        }else if (self.roomUserModel.manager==1)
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
            [self lookRoomUserCardRequest:self.roomHostModel.user_id];
        }

    } else if (event == EMOActionEventRoomManagerClickUser){
        //  管理视图 用户点击事件
        EMOUserInfo *infoM = param[@"userModel"];

        if (infoM.user_id==self.roomUserModel.user_id)
        {
            [self sheetUserAction:@[@"查看资料"] user:infoM];
        }else
        {
            RCVoiceSeatInfo * seatInfo =[self getUserSeatWithUserId:infoM.user_id];
            
            NSString *seatStatus;

            if (seatInfo) {
                seatStatus=@"抱下麦";
            }else
            {
                seatStatus=@"抱上麦";
            }

            if (self.roomUserModel.manager==2)
            {
                NSString *managerStatus=infoM.manager==1?@"取消主持":@"设为主持";

                [self sheetUserAction:@[seatStatus,@"踢出房间",@"查看资料",managerStatus] user:infoM];
            }else if (self.roomUserModel.manager==1)
            {
                if (infoM.manager==2)
                {
                    [self sheetUserAction:@[@"查看资料"] user:infoM];
                }else if (infoM.manager==1)
                {
                    [self sheetUserAction:@[seatStatus,@"查看资料"] user:infoM];
                }else
                {
                    [self sheetUserAction:@[seatStatus,@"踢出房间",@"查看资料"] user:infoM];
                }
            }
        }
        
    }else if (event == EMOActionEventRoomManagerClickManager){
        EMOUserInfo *infoM = param[@"userModel"];

        if (self.roomUserModel.manager==2)
        {
            [self sheetUserAction:@[@"查看资料",@"取消主持"] user:infoM];
        }else if (self.roomUserModel.manager==1)
        {
            [self sheetUserAction:@[@"查看资料"] user:infoM];
        }
    }else if (event == EMOActionEventRoomManagerClickFJUser){
        // 封禁用户点击事件
        EMOBannedModel *infoM = param[@"userModel"];
        
        EMOUserInfo * userM =[EMOUserInfo new];
        userM.avatar=infoM.out_avatar;
        userM.nickname=infoM.out_nickname;
        userM.user_id=infoM.out_user_id;
        userM.op_fjId=infoM.bannedId;
        [self sheetUserAction:@[@"解除封禁"] user:userM];

        
    } else if (event == EMOActionEventRoomAtUserAction){ // at 用户

        if (self.roomExtraModel&&self.roomExtraModel.is_close_screen) {
            HUD(@"房主已关闭公屏");
            return;
        }

        NSString *nameStr = param[@"name"];

        [self.chatInputView inputAction:nameStr isEmoji:NO];

    }else if (event == EMOActionEventRoomExceptional){
        
        EMOUserInfoModel *userModel = param[@"model"];
        [self.view addSubview:self.giftsView];
        self.giftsView.wheatUserArray=self.wheatUserList.mutableCopy;
        self.giftsView.userModel = userModel;
        [self.giftsView startAnimation];
        
    }else if (event == EMOActionEventRoomDownApplyWheat){
        
        EMOUserInfo *user = param[@"model"];
        
        [EMOIMMSGProcess sendGroupCustomMessage:@"KICKING_DOWN_MIC" content:IntToString(user.wheat) groupID:self.chatGroupID fromUser:self.roomUserModel toUser:user];

        [self.micsView downWheatAction:user];
        
    }else if (event == EMOActionEventNewMessage) {// 收到新消息
        
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.chatListView refreshHead];
           int count=  [[RCIMClient sharedRCIMClient] getTotalUnreadCount];
            self.bottomView.chatBtn.selected =count>0?YES:NO;

        });
                
    }else if (event == EMOActionEventRoomTopUp){ // 充值
        
        [self.giftsView closeView];
        
        UIViewController *vc = [NSClassFromString(@"EMOMainWalletVC") new];
        [self.navigationController pushViewController:vc animated:YES];
        
    }else if (event == EMOActionEventRoomDownWheat){
        
        NSInteger wheat = [param[@"wheat"] integerValue];

        [self userUpperAndLowerWheat:wheat isDownSeat:YES];
        
    }else if (event == EMOActionEventRoomFullMessage){
        
        RCMessage *msg = param[@"msg"];

        EMORoomChatModel * model =[EMORoomChatModel mj_objectWithKeyValues:[msg.content.extra mj_JSONData]];

        [self emo_showFullScreenMessageModel:model];

    }else if (event == EMOActionEventRoomMusicLibrary){
        ///音乐库
        EMORoomMusicListPopView *operView = [[EMORoomMusicListPopView alloc]initWithFrame:RootVC.view.bounds];
        if (self.musicView.play_id > 0) {
            operView.play_id = self.musicView.play_id;
        }
        [EMOCommenMethods.currentVC.view addSubview:operView];
        [operView startAnimation];

    }else if (event == EMOActionEventRoomMusicView){
        
        // 音乐面板
        UIView *view = param[@"view"];
        
        dispatch_async(dispatch_get_main_queue(), ^{
            self.musicView.hidden = NO;
            
            [self.musicView showMusicWith:view];
        });
        
    }else if (event == EMOActionEventRoomPlayMusic){
        
        RCVoiceSeatInfo * seatInfo =[self getUserSeatWithUserId:self.roomUserModel.user_id];
        if (!seatInfo)
        {
            HUD(@"您当前不在麦上");
            return;
        }
        NSMutableArray *muscis = param[@"musics"];
        NSInteger index = [param[@"play_index"] integerValue];
        
        self.musicView.selectIndex = index;
        
        self.musicView.musicArr = muscis;
        
        self.musicFloatView.hidden = NO;
//        [self.bottomView openLocalAudio];
        
    }else if (event == EMOActionEventRoomRemoveMusic){
        
        NSInteger ID = [param[@"id"] integerValue];
        
        [self.musicView removeMusicIndex:ID];
        
    }else if (event == EMOActionEventRoomCloseMusic){
        
        [[RCRTCAudioMixer sharedInstance] stop];

        self.musicView.play_id = 0;

        self.musicView.hidden = YES;
        self.musicFloatView.hidden = YES;
        
    }else if (event == EMOActionEventRoomCloseTimer){
        
        [self invalidateTimer];
        
    }else if (event == EMOActionEventRoomChangeVolume){
        
        NSInteger index = [param[@"index"] integerValue];
        
        [self.bottomView changeRoomChangeVolume:index];
        
    }else if (event == EMOActionEventRoomAgoraConnect){
        
        WeakSelf
        [self getRoomDetailRequest:^{
            // 绑定UI信息
            [weakSelf bindUI];

        }];
        
    } else if (event == EMOActionEventRoomAllMicJoin){ //全麦加群
        
        UIViewController *vc = [NSClassFromString(@"EMOAllMicJoinGroupVC") new];
        [self.navigationController pushViewController:vc animated:YES];
        
    }else if (event == EMOActionEventRoomActivity){
        
        if (self.scanAlertView) {
            [self.scanAlertView dismiss];
        }
        
        WeakSelf
        NSInteger eid = [self.allMicGroupView.micGroupDic[@"id"] integerValue];
        [self allMicClickRequest:eid back:^(NSDictionary * _Nullable charmDic) {
            
            EMOScanAlertView *view = [[EMOScanAlertView alloc]initWithFrame:FRAME((KSCREEN_W - 318)/2, (KSCREEN_H-310)/2, 318, 310)];
            [view showInView:weakSelf.view];
            view.eid = eid;
            [view alertResult:charmDic];
            
            self.scanAlertView = view;
        }];
        
    }else if (event == EMOActionEventRoomHostUpdateActivity){
        
        [self.scanAlertView dismiss];
        
        [self bannerListRequest];
        
    }else if (event == EMOActionEventRoomHOpenActivity){
        
        NSMutableArray *users = [EMOUserInfo mj_objectArrayWithKeyValuesArray:param[@"get_ids"]];
        EMOGiftModel *giftInfo = [EMOGiftModel mj_objectWithKeyValues:param[@"gift_info"]];
        NSDictionary *charmDic = [param[@"charm"] mj_JSONObject];

        [self startAnimationAction:users gift:giftInfo view:self.bottomView.giftBtn charm:charmDic];
        
    }else if (event == EMOActionEventRoomCaiquan){ //猜拳
        
        EMORoomChatModel *chat = [EMOIMMSGProcess sendGroupCustomMessage:@"FULL_MSG_CQ" content:[param mj_JSONString] groupID:USER.info.im_config.group_id fromUser:self.roomUserModel toUser:EMOUserInfo.new];
        [self.chatView addNewMessage:chat];

    }else if (event == EMOActionEventRoomReport){
        
        EMOReportController *vc = EMOReportController.new;
        vc.room_id = self.roomDetailModel.room_id;
        vc.titleStr = @"举报房间";
        vc.isRoom=YES;
        [self.navigationController pushViewController:vc animated:YES];
    }else if (event==EMORYActionEventShopAvatarUpdate)
    {
        //更新麦位头像框

        BOOL isUse = [param[@"isUse"] boolValue];

        EMODecorateModel *model = param[@"model"];

        for (EMOUserInfo * userInfo in self.wheatUserList)
        {
            if (userInfo.user_id==self.roomUserModel.user_id) {
                if (isUse)
                {
                    userInfo.seat_url=model.static_url;
                }else
                {
                    userInfo.seat_url=@"";
                }
            }
        }
        self.roomUserModel.seat_url=isUse?model.static_url:@"";
        self.roomUserModel.dress_info.seat_url=isUse?model.static_url:@"";
        [EMOIMMSGProcess sendGroupCustomMessage:@"USER_SEATURL_UPDATE" content:@"USER_SEATURL_UPDATE" groupID:self.roomId fromUser:self.roomUserModel toUser:[EMOUserInfo new]];

        if (self.roomUserModel.user_id==self.roomHostModel.user_id)
        {
            self.roomHostModel.seat_url=isUse?model.animation_url:@"";
            self.roomHostModel.dress_info.seat_url=isUse?model.animation_url:@"";

            dispatch_async(dispatch_get_main_queue(), ^{
                [self.micsView bindRoomHostUserDetail:self.roomUserModel];
            });

        }
        dispatch_async(dispatch_get_main_queue(), ^{
            self.micsView.wheatUserArray=self.wheatUserList.mutableCopy;
            [self.micsView bindMicsUserDetail:self.wheatList];
        });
    }else if (event == EMORYActionEventShopNobleUpdate){ //爵位更新
        
        NSString *nobleIcomStr = param[@"iconStr"];
        if (!KStringIsNull(nobleIcomStr)) {
            if (!self.roomUserModel.nobel_info)
            {
                self.roomUserModel.nobel_info=[EMONobleModel new];
            }
            self.roomUserModel.nobel_info.icon_url=nobleIcomStr;
        }

    }else if (event == EMOActionEventRoomKickOut){ //踢出房间
        
        EMOUserInfo *user = param[@"model"];

        [EMOLiveManager.shared managerKickUserToRoom:IntToString(user.user_id) suc:^{
            
        }];

    }

    
    
#pragma mark  融云代理通知
    else if (event==EMORYActionEventRoomInit)
    {
        [self ryroomKVDidReady];
    }else if (event==EMORYActionEventRoomInfoUpdate)
    {
        RCVoiceRoomInfo * roomInfo = param[@"roomInfo"];

        [self ryroomInfoDidUpdate:roomInfo];
    }else if (event==EMORYActionEventRoomClose)
    {
        [self ryroomDidClosed];
    }else if (event==EMORYActionEventRoomSeatUpdate)
    {
        NSArray * seatInfolist = param[@"seatInfolist"];

        [self ryseatInfoDidUpdate:seatInfolist];
    }else if (event==EMORYActionEventRoomSeatIn)
    {
        NSInteger seatIndex = [param[@"seatIndex"] integerValue];

        NSString *userId =param[@"userId"];
        [self ryuserDidEnterSeat:seatIndex user:userId];
    }else if (event==EMORYActionEventRoomSeatOut)
    {
        NSInteger seatIndex = [param[@"seatIndex"] integerValue];

        NSString *userId =param[@"userId"];
        [self ryuserDidLeaveSeat:seatIndex user:userId];
    }else if (event==EMORYActionEventRoomUserJoin)
    {
        NSString *userId =param[@"userId"];

        [self ryuserDidEnter:userId];
        
    }else if (event==EMORYActionEventRoomUserOut)
    {
        NSString *userId =param[@"userId"];

        [self ryuserDidExit:userId];

    }else if (event==EMORYActionEventRoomUserSpeaking)
    {
        BOOL speaking =[param[@"speaking"] boolValue];

        NSInteger index = [param[@"index"] integerValue];
        NSInteger level = [param[@"level"] integerValue];

        [self ryseatSpeakingStateChanged:speaking atIndex:index audioLevel:level];

    }else if (event==EMORYActionEventRoomPickSeat)
    {
        NSString *userId =param[@"userId"];

        [self rypickSeatDidReceiveBy:userId];
    }else if (event==EMORYActionEventRoomKickSeat)
    {
        NSInteger seatIndex = [param[@"seatIndex"] integerValue];

        [self rykickSeatDidReceive:seatIndex];
    }else if (event==EMORYActionEventRoomSeatDidAccept)
    {
        [self ryrequestSeatDidAccept];
        
    }else if (event==EMORYActionEventRoomSeatDidReject)
    {
        [self ryrequestSeatDidReject];
        
    }else if (event==EMORYActionEventRoomSeatListChange)
    {
        [self ryrequestSeatListDidChange];
    }else if (event==EMORYActionEventRoomUserDidKick)
    {
        NSString *targetId =param[@"targetId"];

        NSString *userId =param[@"userId"];

        
        [self ryuserDidKickFromRoom:targetId byUserId:userId];
    }else if (event==EMORYActionEventRoomMessageNoti)
    {
        RCMessage *message =param[@"message"];

        [self rymessageDidReceive:message];
    }
#pragma mark  banner跳转
    else if (event == EMOActionEventRoomBannerAction){
        
        EMOBannerModel *model = param[@"model"];
        NSInteger index = [param[@"index"] integerValue];
        NSString *gameTitleStr = param[@"title"];

        if (self.gameView) {
//            if (self.gameView.selectIndex == index) {
//                return;
//            }

            [self.gameView closeView];
        }

        if ([model.jump_address containsString:@"http"]){

            [EMOAPPTool toWebController:model.title url:model.url navi:YES];
            return;
        }else if ([model.jump_address isEqualToString:@"hljp"]){
            
            EMOAPPTool.shared.gameStr = @"hljp";
            self.gameView= [[EMOSuperRounndPanView alloc]initWithFrame:self.view.bounds];
            [self.view addSubview:self.gameView];
            [self.gameView startAnimation];
            
        }else if ([model.jump_address isEqualToString:@"wzdg"]){
            //转盘 --- 王者帝国
            EMOAPPTool.shared.gameStr = @"wzdg";
            self.gameView= [[EMOSuperRounndPanView alloc]initWithFrame:self.view.bounds];
            [self.view addSubview:self.gameView];
            [self.gameView startAnimation];
            
        }else if ([model.jump_address isEqualToString:@"plp"]){
            //抽奖 --- 漂流瓶
            EMOAPPTool.shared.gameStr = @"plp";
            self.gameView= [[EMORoundPanView alloc]initWithFrame:self.view.bounds];
            [self.view addSubview:self.gameView];
            [self.gameView startAnimation];
            
        }else if ([model.jump_address isEqualToString:@"shsj"]){
            //抽奖 --- 深海世界
            EMOAPPTool.shared.gameStr = @"shsj";
            self.gameView= [[EMORoundPanView alloc]initWithFrame:self.view.bounds];
            [self.view addSubview:self.gameView];
            [self.gameView startAnimation];
            
        }
        self.gameView.gameTitle=KIFISNULL(gameTitleStr);
//        self.gameView.selectIndex = index;

        WS(weakSelf);
        self.gameView.closeViewBlock = ^{
            weakSelf.gameView = nil;
        };
    }
    else if (event == EMOActionEventRoomGiftShow)
    {
        self.isShowGift=[EMOAPPTool giftShow];
        if (!self.isShowGift)
        {
            [self endAnimation];
            
        }
    }

    
#pragma mark  抽奖通知
    else if (event == EMOActionEventRoomlotteryResult){
        
        EMORoomChatModel *model;
        EMOLotteryModel   * roomLotteryInfo = param[@"model"];
        
        NSString * gameStr =param[@"gameTitle"];
        if ([roomLotteryInfo isKindOfClass:EMOLotteryModel.class])
        {
            if (roomLotteryInfo.price >= 999)
            {
                model = [EMOIMMSGProcess sendGroupLotteryMessage:@"ROOM_LOTTERY" groupID:USER.info.im_config.group_id fromUser:self.roomUserModel lottery:roomLotteryInfo];

                if (roomLotteryInfo.price >= 999) {
                    
                    EMORoomChatModel * chat = EMORoomChatModel.new;
                    chat.fromUserInfo = self.roomUserModel;
                    chat.content = gameStr;
                    chat.roomLotteryInfo = roomLotteryInfo;
                    chat.roomInfo = self.roomDetailModel;
                    chat.opt = @"FULL_SERVICE_LOTTERY_NOTICE";
                    
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [EMOAnimationManager.shared fullServiceGift:chat];
                    });

                    EMORoomChatModel * lotteryChat=[EMOIMMSGProcess sendGroupFullLotteryMessageContent:gameStr lotery:roomLotteryInfo fromUser:self.roomUserModel];
                }
                [self.chatView addNewMessage:model];

            }

        }
    }
    /*else if (event == EMOActionEventRoomSendRed){ // 发红包
        
        EMOSendRedBoxView *redBoxView = [[EMOSendRedBoxView alloc]init];
        [redBoxView  showInView:self.view];
        
    }else if (event == EMOActionEventRoomOpenRed){ // 红包列表
        
        WeakSelf
        [self.listBoxView  showInView:self.view];
        self.listBoxView.redpackCountBlock = ^(NSInteger count) {
            if (!count) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    weakSelf.redBtn.hidden = YES;
                });
            }
        };
        
    }else if (event == EMOActionEventRoomGradRed){
        // 抢红包
        EMOGradRedBoxView *gradBoxView = [[EMOGradRedBoxView alloc]init];
        gradBoxView.model = param[@"model"];
        [gradBoxView showInView:self.view];
        
    }
     */

    else if (event == EMOActionEventRoomQiangKouLing){
        
        if (self.roomExtraModel&&self.roomExtraModel.is_close_screen) {
            HUD(@"房主已关闭公屏");
            return;
        }
        
        [self.view addSubview:self.chatInputView];
        
        [self.chatInputView lockPwdInputAction:param[@"lock_pwd"] ID:[param[@"id"] integerValue]];
        
    }else if (event == EMOActionEventRoomKouLingSend){
        
        if ([param[@"id"] integerValue] > 0) {
            
            [self qiangKouLingRed:param];
            
        }
        
    }else if (event == EMOActionEventRoomRedClose){
        
        NSInteger group_id = [param[@"groupID"] integerValue];
        
        if (group_id == self.roomDetailModel.room_id) {
            self.redBtn.hidden = YES;
        }
        
    }else if (event == EMOActionEventRoomRedDetail){
        
        UIViewController *vc = [NSClassFromString(@"EMORedPakgDetailVC") new];
        [self.navigationController pushViewController:vc animated:YES];
        
    }

    
}

#pragma mark RongYun
/// 收取信息回调
/// @param message 收到的消息
- (void)rymessageDidReceive:(RCMessage *)message
{
    NSLog(@"收取信息回调___%@",message.content);
    
    if (message.conversationType==ConversationType_CHATROOM)
    {
        
        id chatMessage =message.content;
        if ([chatMessage isMemberOfClass:[RCChatroomKVNotificationMessage class]])
        {
            RCChatroomKVNotificationMessage * kvMessage =(RCChatroomKVNotificationMessage *)chatMessage;
            
            if ([kvMessage.key isEqualToString:@"heat"])
            {
                self.roomDetailModel.heat=kvMessage.value.integerValue;
                dispatch_async(dispatch_get_main_queue(), ^{
                    [self.naviView updateHeatValue:kvMessage.value.integerValue];
                });
            }
        }else if ([chatMessage isMemberOfClass:[RCTextMessage class]])
        {
            RCTextMessage * textMessage =(RCTextMessage *)chatMessage;
            EMORoomChatModel * model =[EMORoomChatModel mj_objectWithKeyValues:[textMessage.extra mj_JSONData]];
            if (model.imType == TEXT_MSG) {
                
                [self.chatView addNewMessage:model];
                
            }
        }else if ([chatMessage isMemberOfClass:[EMOChatMessage class]])
        {
            EMOChatMessage * msg =(EMOChatMessage *)chatMessage;
            EMORoomChatModel * model =[EMORoomChatModel mj_objectWithKeyValues:[msg.extra mj_JSONData]];

            if (model.imType == TEXT_MSG) {
                
                [self.chatView addNewMessage:model];
                
            } else if (model.imType == NOTE) {
                [self.chatView addNewMessage:model];
            } else if (model.imType == CUSTOM_FACE_MSG) {

                NSDictionary *dict = @{
                    @"gifUrl":model.content,
                    @"id":@(0),
                    @"result":@(0)
                };
                
                if (model.fromUserInfo.wheat > 0) {
                    
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [self.micsView mikeGifShowAction:model.fromUserInfo result:dict];
                    });

                }else if (model.fromUserInfo.user_id == self.roomHostModel.user_id){
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [self.micsView mikeGifShowAction:dict];
                    });

                }
                
                [self.chatView addNewMessage:model];
                
            } else if (model.imType == CUSTOM_GAME_FACE_MSG) {
                
                NSDictionary *modelDic = [model.content mj_JSONObject];
                if (modelDic.count == 0) {
                    return;
                }
                
                if (model.fromUserInfo.wheat > 0) {
                    
                    [self.micsView mikeGifShowAction:model.fromUserInfo result:modelDic];
                    
                }else if (model.fromUserInfo.user_id == self.roomHostModel.user_id){
                    
                    [self.micsView mikeGifShowAction:modelDic];

                }else{
                    
                    model.content = modelDic[@"resultUrl"];
                    [self.chatView addNewMessage:model];

                }
                
            }else if (model.imType == UP_TO_MIC){
                
                [self.micsView upWheatAction:model.fromUserInfo];
                
            }else if (model.imType == DOWN_FROM_MIC){
                
                [self.micsView downWheatAction:model.fromUserInfo];
                
            }else if (model.imType == JOIN_CHAT){
                
    //            // 判断是房主 应变更离线状态
    //            if (model.fromUserInfo.user_id == self.roomHostModel.user_id) {
    //                [self.micsView hostUserLeave:YES];
    //            }
                
                [self.chatView addNewMessage:model];
                if (model.fromUserInfo.dress_info) {
                    [self playSeatPlayer:model.fromUserInfo];
                }
                
                if (model.fromUserInfo.dress_info) {
                    [self playJoinPlayer:model.fromUserInfo];
                }
                                
            }else if (model.imType == GIFT){
                
                [self roomSvgGift:model];
                            
                EMOUserInfo *toUser = model.toUserInfo;

                if (toUser.user_id == self.roomUserModel.user_id) {
                    
                    self.roomUserModel.charm = toUser.charm;
                }
                
                if (toUser.user_id == self.roomHostModel.user_id) {
                    
                    self.roomHostModel.charm = toUser.charm;
                    
                    dispatch_async(dispatch_get_main_queue(), ^{

                        [self.micsView bindRoomHostUserDetail:self.roomHostModel];
                    });
                }
                
                if ([self wheatUserListIsHaveUser:toUser.user_id])
                {
                    [self updateWheatUserCharmInfoWith:toUser.user_id charmNum:toUser.charm];
                }

                dispatch_async(dispatch_get_main_queue(), ^{
                    [self giftAnimation:toUser view:self.bottomView.giftBtn gift:model.giftInfo];
                    self.micsView.wheatUserArray=self.wheatUserList.mutableCopy;
                    [self.micsView bindMicsUserDetail:self.wheatList];
                    
                    [self.chatView addNewMessage:model];

                });
                            
            }else if (model.imType == ROOM_GIFT) {
                // 房间内送礼通知
                [self emo_showGiftMessageModel:model];
                
            } else if (model.imType == CLOSE_SCREEN){
                
                NSInteger isClose = [model.content integerValue]; // 1关闭公屏 0开启
                self.roomDetailModel.is_close_screen = isClose;
                
                HUD(self.roomDetailModel.is_close_screen? @"公屏关闭了":@"公屏开启了");
                
                if (self.roomDetailModel.is_close_screen) {

                    [self.chatView closeScreenChat];
                    
                }
                
            }else if (model.imType == LOCK_WHEAT){ // 锁麦
                
                NSInteger way = [model.content integerValue];
                if (way > 0) {
                    EMOWheatList *list = self.wheatList[way - 1];
                    list.wheat = way;
    //                list.is_wheat_lock = YES;
                    
                    [self.micsView lockWheatAction:list];
                }
                
                if (self.roomUserModel.user_id == model.toUserInfo.user_id) {
                    self.roomUserModel.wheat = 0; // 下麦

                    EMOWheatList *list = self.wheatList[way - 1];
                    list.wheat = 0;
    //                [self.bottomView userUpDownWheat:list];
                }
                
            }else if (model.imType == UN_LOCK_WHEAT){ // 解麦
                
                NSInteger way = [model.content integerValue];
                if (way > 0) {
                    EMOWheatList *list = self.wheatList[way - 1];
                    list.wheat = way;
    //                list.is_wheat_lock = NO;
                    
                    [self.micsView lockWheatAction:list];
                    
                    if (way==self.roomUserModel.wheat)
                    {
                        [[EMOLiveManager shared] enableLocalAudio:NO];
                    }
                }
                
            }else if(model.imType == CLOSE_ROOM){
                
                HUD(@"房间已关闭");
                [YBPopupMenu dismissAllPopupMenu];

                dispatch_async(dispatch_get_main_queue(), ^{
                    [self dismissViewControllerAnimated:YES completion:^{
                        
                        [EMOLiveManager.shared closeRoomActionsuc:^{
                            
                        }];
                        
                    }];
                });
                
            }else if (model.imType == KICKING_DOWN_MIC){
                
                NSInteger way = [model.content integerValue];
                if (model.toUserInfo.user_id == self.roomUserModel.user_id) {
                    
                    self.roomUserModel.wheat = 0; // 下麦
                    [self.micsView downWheatAction:model.toUserInfo];
                    
                    EMOWheatList *list = self.wheatList[way - 1];
                    list.wheat = 0;
    //                [self.bottomView userUpDownWheat:list];
                    
                    HUD(@"你已被抱下麦");
                }else{
                    
                    [self.micsView baoDownWheatAction:way];

                }
                
            }else if (model.imType == CLOSE_CHARM){
                
                NSInteger way = [model.content integerValue];

                if (way == 0) {
                    [self.micsView charmChange:NO];
                }else{
                    [self.micsView charmChange:NO wheat:way];
                    
                    if (way == 9) {
                        [self.micsView charmChange:NO];
                        self.roomDetailModel.charm_status = NO;
                    }
                }
                
            }else if (model.imType == OPEN_CHARM){
                
                NSInteger way = [model.content integerValue];

                if (way == 0) {
                    
                    [self.micsView charmChange:YES];
                }else{
                    [self.micsView charmChange:YES wheat:way];
                    
                    if (way == 9) {
                        [self.micsView charmChange:YES];
                        self.roomDetailModel.charm_status = YES;
                    }
                }

            }else if (model.imType == CLEAR_CHARM){
                ///清除魅力值后更新
                ///
                EMOUserInfo *toUser = model.toUserInfo;
                if (toUser.user_id==self.roomUserModel.user_id)
                {
                    self.roomUserModel.charm=0;
                }
                if (toUser.user_id==self.roomHostModel.user_id)
                {
                    self.roomHostModel.charm=0;
                    dispatch_async(dispatch_get_main_queue(), ^{

                        [self.micsView bindRoomHostUserDetail:self.roomHostModel];
                    });
                }
                
                if ([self wheatUserListIsHaveUser:toUser.user_id])
                {
                    [self updateWheatUserCharmInfoWith:toUser.user_id charmNum:0];
                }
                
                dispatch_async(dispatch_get_main_queue(), ^{
                    self.micsView.wheatUserArray=self.wheatUserList.mutableCopy;
                    [self.micsView bindMicsUserDetail:self.wheatList];
                });

                
            } else if (model.imType == COUNTDOWN){
                
                NSDictionary *dict = [model.content mj_JSONObject];
                
                NSInteger wheat = [dict[@"wheat"] integerValue];
                NSInteger second = [dict[@"end_time"] integerValue];

                [self.micsView downSecondAction:wheat second:second];
                
            }else if (model.imType == CLOSE_COUNTDOWN){
                
                NSInteger way = [model.content integerValue];

                [self.micsView cancelSecondAction:way];

            }else if (model.imType == AT_TEXT_MSG){ // @消息
                
                [self.chatView addNewMessage:model];

            }else if (model.imType == HOLD_WHEAT){ // 用户被抱上麦
                
                NSDictionary *dict = [model.content mj_JSONObject];
                NSInteger wheat = [dict[@"wheat"] integerValue];
                NSInteger user_id = [dict[@"user_id"] integerValue];
                
                if (user_id == self.roomUserModel.user_id) {
                    
                    self.roomUserModel.wheat = wheat; // 上麦
                    [self.micsView upWheatAction:self.roomUserModel];

                    [EMOIMMSGProcess sendGroupCustomMessage:@"UP_TO_MIC" content:@"" groupID:self.chatGroupID fromUser:self.roomUserModel toUser:EMOUserInfo.new];
                    
                    EMOWheatList *list = EMOWheatList.new;
                    if (wheat > 0) {
                        
                        list = self.wheatList[wheat - 1];
                        list.user_info = self.roomUserModel;
                    }
                    
    //                [self.bottomView userUpDownWheat:list];
                    
                    HUD(@"你被抱上麦，快来聊天吧~");

                }
                
            }else if (model.imType == WHEAT_TYPE){ // 切换麦序模式

                self.roomDetailModel.wheat_type = [model.content integerValue];
                dispatch_async(dispatch_get_main_queue(), ^{
                    self.peopleView.hidden = !self.roomDetailModel.wheat_type;
                });
            }else if (model.imType == ROOM_EDIT){
                
                EMORoomModel *roomModel = [EMORoomModel mj_objectWithKeyValues:model.content];
                            
                self.roomDetailModel.room_name = roomModel.room_name;
                self.roomDetailModel.note = roomModel.note;
                self.roomDetailModel.backimg_url = roomModel.backimg_url;
                self.roomDetailModel.pwd = roomModel.pwd;

                [self.backgroundImgView emo_AFImage:self.roomDetailModel.backimg_url placehoderImage:@" "];;

                // 绑定导航位置 房主、房间信息
                [self.naviView bindHostUserInfo:self.roomHostModel room:self.roomDetailModel user:self.roomUserModel];
                
            }else if (model.imType == MANAGER_OPERATE){
                ///麦位管理身份变更
                EMOUserInfo *user = model.toUserInfo;
                
                if (user.user_id == self.roomUserModel.user_id) {
                    HUD(FORMAT(@"%@",user.manager==1?@"您被设为主持身份":@"您被取消主持身份"));
                    
                    self.roomUserModel.manager = user.manager;
                }
                
                if ([self wheatUserListIsHaveUser:user.user_id])
                {
                    for (EMOUserInfo * userInfo in self.wheatUserList)
                    {
                        if (userInfo.user_id==user.user_id) {
                            userInfo.manager=user.manager;
                        }
                    }
                    
                }
                dispatch_async(dispatch_get_main_queue(), ^{
                    self.micsView.wheatUserArray=self.wheatUserList.mutableCopy;
                    [self.micsView bindMicsUserDetail:self.wheatList];

                        // 绑定导航位置 房主、房间信息
                    [self.naviView bindHostUserInfo:self.roomHostModel room:self.roomDetailModel user:self.roomUserModel];
                });
            }else if (model.imType == KICK_ROOM){ // 踢出房间
                
                if (self.roomUserModel.user_id == model.toUserInfo.user_id) {
                    // 执行退房操作
                    HUD(@"你已被踢出房间");
                    [self.micsView upWheatAction:self.roomUserModel];

                    [self invalidateTimer];

                    [self exitRoomAction];
                    
                }
                
            }
            else if (model.imType == SWITCH_MIC){

                [self.micsView upWheatAction:model.toUserInfo];
                
            }else if (model.imType == ROOM_LOTTERY){
                
                [self.chatView addNewMessage:model];

            }else if (model.imType == IM_USER_INFO_UPDATE){
                
                WeakSelf
                [self getRoomDetailRequest:^{
                    // 绑定UI信息
                    [weakSelf bindUI];

                }];
                
            }else if (model.imType == MANGHE_GIFT){

                [self roomSvgGift:model];
                
            }else if (model.imType == FULL_MSG_CQ){
                
                [self.chatView addNewMessage:model];
                
            }else if (model.imType == EXIT_ROOM) {
                
                // 判断是房主 应变更离线状态
                if (model.fromUserInfo.user_id == self.roomHostModel.user_id) {
                    [self.micsView hostUserLeave:NO];
                    
                }
                
                if (model.fromUserInfo.wheat > 0) {
                    
                    [self.micsView baoDownWheatAction:model.fromUserInfo.wheat];
                    
                }else{
                    if (model.fromUserInfo.user_id == self.roomHostModel.user_id) {
                        
                        [self invalidateTimer];
                        
                        [self exitRoomAction];
                        HUD(@"该房间已被房主解散");
                    }
                }
                
            }else if (model.imType == APPLY_ROOM_COUNT){ // 申请上麦人数
                ///融云取消使用
                NSInteger count = [model.content integerValue];
                self.peopleView.numLab.text = FORMAT(@"%zd人排麦",count);
                
            }else if (model.imType == USER_SEATURL_UPDATE){ // 用户座位框更新

                //更新麦位头像框
                if ([self wheatUserListIsHaveUser:model.fromUserInfo.user_id])
                {
                    for (EMOUserInfo * userInfo in self.wheatUserList)
                    {
                        if (userInfo.user_id==model.fromUserInfo.user_id) {
                            userInfo.seat_url=KIFISNULL(model.fromUserInfo.seat_url);
                        }
                    }
                }
                if (model.fromUserInfo.user_id==self.roomHostModel.user_id)
                {
                    self.roomHostModel.seat_url=KIFISNULL(model.fromUserInfo.seat_url);
                    self.roomHostModel.dress_info.seat_url=KIFISNULL(model.fromUserInfo.seat_url);

                    dispatch_async(dispatch_get_main_queue(), ^{
                        [self.micsView bindRoomHostUserDetail:self.roomHostModel];
                    });
                }

                dispatch_async(dispatch_get_main_queue(), ^{
                    self.micsView.wheatUserArray=self.wheatUserList.mutableCopy;
                    [self.micsView bindMicsUserDetail:self.wheatList];
                });
            }
        }
    }
}

- (void)emo_showFullScreenMessageModel:(EMORoomChatModel *)model {
    
    if ([model.opt isEqualToString:@"FULL_SERVICE_LOTTERY_NOTICE"])
    {
        dispatch_async(dispatch_get_main_queue(), ^{
            [EMOAnimationManager.shared fullServiceGift:model];
        });

    }else
    {
//        EMORoomChatModel *fullModel = [EMORoomChatModel new];
//        fullModel.roomInfo = model.roomInfo;
//        fullModel.fromUserInfo = model.fromUserInfo;
//        fullModel.giftInfo = model.giftInfo;
//        fullModel.opt = model.opt;
//        EMOUserInfo *toUserInfo = [EMOUserInfo mj_objectWithKeyValues:toUserInfoDict];
//        fullModel.toUserInfo = toUserInfo;
        dispatch_async(dispatch_get_main_queue(), ^{
            [EMOAnimationManager.shared fullServiceGift:model];
        });

//        if (model.receivers.count > 0) {
//            for (NSDictionary *toUserInfoDict in model.receivers) {
                
//            }
//        }

    }

}

- (void)emo_showGiftMessageModel:(EMORoomChatModel *)model {
    
    if (model.receivers.count > 0) {
        
        for (NSDictionary *toUserInfoDict in model.receivers) {
            
            EMORoomChatModel *chatModel = [EMORoomChatModel new];
            
            chatModel.giftInfo = model.giftInfo;
            chatModel.fromUserInfo = model.fromUserInfo;
            chatModel.opt = @"GIFT";
            
            EMOUserInfo *toUserInfo = [EMOUserInfo mj_objectWithKeyValues:toUserInfoDict];

            chatModel.toUserInfo = toUserInfo;            
            
            // 送礼动画
            [self roomSvgGift:chatModel];
            
            if (toUserInfo.user_id == self.roomUserModel.user_id) {
                
                self.roomUserModel.charm = toUserInfo.charm;
            }
            
            if (toUserInfo.user_id == self.roomHostModel.user_id) {
                
                self.roomHostModel.charm = toUserInfo.charm;
                
                dispatch_async(dispatch_get_main_queue(), ^{

                    [self.micsView bindRoomHostUserDetail:self.roomHostModel];
                });
            }
            
            if ([self wheatUserListIsHaveUser:toUserInfo.user_id]) {
                
                [self updateWheatUserCharmInfoWith:toUserInfo.user_id charmNum:toUserInfo.charm];
            }

            dispatch_async(dispatch_get_main_queue(), ^{
                
                [self giftAnimation:toUserInfo view:self.bottomView.giftBtn gift:model.giftInfo];
                
                self.micsView.wheatUserArray = self.wheatUserList.mutableCopy;
                
                [self.micsView bindMicsUserDetail:self.wheatList];
                
                // 添加公屏消息
                [self.chatView addNewMessage:chatModel];
            });
        }
    }
}

@end
