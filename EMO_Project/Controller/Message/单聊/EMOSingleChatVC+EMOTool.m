//
//  EMOSingleChatVC+EMOTool.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import "EMOSingleChatVC+EMOTool.h"

@implementation EMOSingleChatVC (EMOTool)

- (void)updateConversation:(NSArray *)msgs isRefresh:(BOOL)isRefresh callBack:(void(^)(void))callBlack{
    
    if (isRefresh) {

        for (RCMessage * msg in msgs) {

            [self handlerChatMessage:msg shouldRefresh:isRefresh image:nil isNewMsg:NO];

            if (self.lastMsgTimestamp==0|| [self shouldRefreshShowDate:msg.sentTime]) {
                NSString *time = [NSDate convertMessageTime:msg.sentTime/1000];

                EMOChatModel *model = EMOChatModel.new;
                model.isDate = YES;
                model.time = time;
                [self.dataArr insertObject:model atIndex:0];

                self.lastMsgTimestamp = msg.sentTime;
            }

        }
    }else {
        for (NSInteger j = msgs.count - 1; j >= 0; --j) {
            RCMessage * msg = msgs[j];

            if (self.lastMsgTimestamp ==0|| [self  shouldShowDate:msg.sentTime date:self.lastMsgTimestamp]) {

                NSString *time = [NSDate convertMessageTime:msg.sentTime/1000];

                EMOChatModel *model = EMOChatModel.new;
                model.isDate = YES;
                model.time = time;
                [self.dataArr addObject:model];

                self.lastMsgTimestamp = msg.sentTime;
            }

            [self handlerChatMessage:msg shouldRefresh:isRefresh image:nil isNewMsg:NO];
        }
    }
    dispatch_async(dispatch_get_main_queue(), ^{
        if (isRefresh) {
            [self.tbView.mj_header endRefreshing];
            [self.tbView reloadData];

            if (callBlack) {
                callBlack();
            }
        }else{
            [self reloadScrollViewPosition];
        }
    });

}


- (void)handlerChatMessage:(RCMessage*)msg shouldRefresh:(BOOL)isRefresh image:(UIImage *)image isNewMsg:(BOOL)isNewMsg
{
    if (isNewMsg && (self.lastMsgTimestamp==0|| [self shouldShowDate:msg.sentTime date:self.lastMsgTimestamp])) {

        NSString *time = [NSDate convertMessageTime:msg.sentTime/1000];

        EMOChatModel *model = EMOChatModel.new;
        model.isDate = YES;
        model.time = time;
        [self.dataArr addObject:model];
        
       self.lastMsgTimestamp = msg.sentTime;
    }


    EMOChatModel *model = EMOChatModel.new;
    model.msg = msg;
    
    if (image) {
        model.image = image;
    }
    
    if (isRefresh) {
        [self.dataArr insertObject:model atIndex:0];
    }else {
        [self.dataArr addObject:model];
    }
    [[RCIMClient sharedRCIMClient] setMessageReceivedStatus:msg.messageId
                                             receivedStatus:ReceivedStatus_READ];

    
    dispatch_async(dispatch_get_main_queue(), ^{
        if (isNewMsg) {
            [self reloadScrollViewPosition];
        }
    });
}

- (void)reloadScrollViewPosition
{
    
    [self.tbView reloadData];

    [UIView animateWithDuration:0.25 animations:^{
        if (self.dataArr.count > 0){
            NSIndexPath * indexPath = [NSIndexPath indexPathForRow:self.dataArr.count - 1 inSection:0];
            [self.tbView scrollToRowAtIndexPath:indexPath atScrollPosition:UITableViewScrollPositionBottom animated:YES];
        }
    }];
}


- (BOOL)shouldRefreshShowDate:(long long)big
{
    NSDate *lastDate = [NSDate dateWithTimeIntervalSince1970:self.lastMsgTimestamp/1000];
    NSDate *messageDate = [NSDate dateWithTimeIntervalSince1970:big/1000];

    if([lastDate timeIntervalSinceDate:messageDate] > 3 * 60){
        return YES;
    }
    return NO;
}

- (BOOL)shouldShowDate:(long long)big date:(long long)lastMsgTimestamp
{
    NSDate *lastDate = [NSDate dateWithTimeIntervalSince1970:lastMsgTimestamp/1000];
    NSDate *messageDate = [NSDate dateWithTimeIntervalSince1970:big/1000];

    if([messageDate timeIntervalSinceDate:lastDate] > 3 * 60){
        return YES;
    }
    return NO;
}



//发送阅读回执
-(void)sendMessageReadStatus
{
    [[RCCoreClient sharedCoreClient] sendReadReceiptMessage:ConversationType_PRIVATE targetId:self.user_id time:self.lastMsg.sentTime success:^{
        
    } error:^(RCErrorCode nErrorCode) {
        
    }];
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
        @"room_id":@"0",
        @"get_ids":[userDic mj_JSONString]
    }.mutableCopy;
    
    if (type == EMORoomGiftBlindBox || model.is_manghe) {
        [dict setValue:@(num) forKey:@"num"];
        [dict setValue:@(model.id) forKey:@"id"];
    }else{
        [dict setValue:@(num) forKey:@"num"];
        [dict setValue:@(model.id) forKey:@"gift_id"];
    }
    
    
    WS(weakSelf);
    [self sendGiftAction:dict giftType:type model:model succ:^(NSDictionary * _Nullable charmDic) {
        if (weakSelf.isRoomCome) {
            [weakSelf.giftsView closeView];
        }
        if (type == EMORoomGiftBlindBox || model.is_manghe)
        {
            ///盲盒礼物
                succ(YES);


        }else{
            
            EMOChatGiftMessage * msg =[EMOChatGiftMessage messageWithContent:model.animation_url];
            EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
            messageModel.toUserInfo=self.toUserInfo;
            EMOUserInfo * userM =[EMOUserInfo new];
            userM.nickname=USER.info.nickname;
            userM.avatar=USER.info.avatar;
            userM.user_id=USER.info.user_id;
            userM.sex=USER.info.sex;

            messageModel.fromUserInfo=userM;
            messageModel.giftModel=model;

            msg.extra=[messageModel mj_JSONString];
            
            [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:self.user_id content:msg pushContent:@"您收到一条礼物信息" succ:^(long messageId) {
                RCMessage * tempMessage =[[RCCoreClient sharedCoreClient] getMessage:messageId];
                weakSelf.lastMsg = tempMessage;
                [weakSelf uploadTagMessage];
                weakSelf.lastMineMsgTimestamp=tempMessage.sentTime;
                weakSelf.isSend=YES;

                [weakSelf handlerChatMessage:tempMessage shouldRefresh:NO image:nil isNewMsg:YES];

            }];

            succ(YES);

        }

        
    }];
    
    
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
            
        }
    }];
    
}

@end
