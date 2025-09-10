//
//  EMOChatTalkCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/8.
//

#import "EMOChatTalkCell.h"

@interface EMOChatTalkCell ()
@property (nonatomic, strong) UIImageView *iconImage;
@property (nonatomic, strong) UILabel *titleLab;
@end


@implementation EMOChatTalkCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        [self.view addSubview:self.iconImage];

    }
    return self;
}
- (void)onUserInfoUpdate:(NSNotification *)notification
{
    NSDictionary *userInfoDic = notification.object;

    NSLog(@"_获取到用户信息1__%@",userInfoDic);

    if (self.message.messageDirection==MessageDirection_RECEIVE)
    {
        if ([self.message.senderUserId isEqualToString:userInfoDic[@"userId"]])
        {
            [self updateUserInfoUI:userInfoDic[@"userInfo"]];
        }
    }
}
- (void)updateUserInfoUI:(RCUserInfo *)userInfo {
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        if (userInfo.portraitUri.length > 0) {
            [weakSelf.avatarView setImageURL:[NSURL URLWithString:userInfo.portraitUri]];
        }
    });
}


- (void)cellDataObj:(EMOChatModel *)model{
    self.message = model.msg;
    RCMessage *msg = model.msg;

    EMOTalkMessage * content =(EMOTalkMessage *)msg.content;
    
    
    if (content.duration>1000)
    {
        self.titleLab.text = FORMAT(@"通话时长:%@",[self getReadableStringForTime:(long)content.duration/1000]);
    }else
    {
        self.titleLab.text=[self getReadableStringForMessageCell:content.hangupReason];
    }
    if (msg.messageDirection==MessageDirection_SEND)
    {

        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
        [self makeConstraints:YES];
        self.userID = USER.info.user_id;

    }else
    {
        RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:model.msg.targetId];

        [self.avatarView emo_AFImage:userInfo.portraitUri placehoderImage:DEFAULT_USERHEAD];
        [self makeConstraints:NO];
        self.userID=[[EMOAPPTool chatToUserID:model.msg.targetId] integerValue];
    }

}
- (NSString *)getReadableStringForTime:(long)sec {
    if (sec < 60 * 60) {
        return [NSString stringWithFormat:@"%02ld:%02ld", sec / 60, sec % 60];
    } else {
        return [NSString stringWithFormat:@"%02ld:%02ld:%02ld", sec / 60 / 60, (sec / 60) % 60, sec % 60];
    }
}

- (void)makeConstraints:(BOOL)isSelf{
    
    if (isSelf) {
        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
//        self.unRedLab.hidden = YES;
//        self.view.backgroundColor = FCOLOR(@"#8886F7");
//        self.titleLab.textColor = FCOLOR(@"#ffffff");
        
        self.view.backgroundColor = FCOLOR(@"#ffffff");
        self.titleLab.textColor = FCOLOR(@"#141414");

        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-60);
            make.left.mas_greaterThanOrEqualTo(60);
            make.bottom.mas_equalTo(-20);
        }];
        
        [self.iconImage mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-15);
            make.size.mas_equalTo(SIZE(16, 8));
            make.centerY.mas_equalTo(0);
        }];

        [self.titleLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.right.mas_equalTo(self.iconImage.mas_left).offset(-16);
            make.top.mas_equalTo(14);
            make.bottom.mas_equalTo(-14);
            make.height.mas_greaterThanOrEqualTo(15);
        }];
        
    }else{
                
        self.unRedLab.hidden = YES;
        self.view.backgroundColor = FCOLOR(@"#ffffff");
        self.titleLab.textColor = FCOLOR(@"#141414");
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(60);
            make.right.mas_lessThanOrEqualTo(-60);
            make.bottom.mas_equalTo(-10);
        }];
        
        [self.iconImage mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.size.mas_equalTo(SIZE(16, 8));
            make.centerY.mas_equalTo(0);
        }];

        [self.titleLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.iconImage.mas_right).offset(16);
            make.right.mas_equalTo(-16);
            make.top.mas_equalTo(14);
            make.bottom.mas_equalTo(-14);
            make.height.mas_greaterThanOrEqualTo(15);
        }];
    }
}

- (NSString *)getReadableStringForMessageCell:(RCCallDisconnectReason)hangupReason {
    NSString *hangupReasonString = nil;
    if (hangupReason <= 0) {
        hangupReason = 1;
    }
    switch (hangupReason) {
        case RCCallDisconnectReasonBusyLine:
            hangupReasonString =@"未接听";
            break;
        case RCCallDisconnectReasonNoResponse:
            hangupReasonString =@"未接听";
            break;
        case RCCallDisconnectReasonNetworkError:
            hangupReasonString =@"本地网络错误";
        case RCCallDisconnectReasonRemoteNetworkError:
            hangupReasonString =@"对方网络错误";
            break;
        case RCCallDisconnectReasonAddToBlackList:
            hangupReasonString =@"已被对方加入黑名单";
            break;
        default:
            hangupReasonString = [self getGeneralReadableString:hangupReason];
            break;
    }
    return hangupReasonString;
}

- (NSString *)getReadableStringForCallViewController:(RCCallDisconnectReason)hangupReason {
    NSString *hangupReasonString = nil;
    switch (hangupReason) {
        case RCCallDisconnectReasonNoResponse:
            hangupReasonString =@"未接听";
            break;
        case RCCallDisconnectReasonNetworkError:
            hangupReasonString =@"本地网络错误";
            break;
        case RCCallDisconnectReasonRemoteNetworkError:
            hangupReasonString =@"对方网络错误";
            break;
        case RCCallDisconnectReasonRemoteBusyLine:
            hangupReasonString =@"对方忙，请稍后再拨";
            break;
        case RCCallDisconnectReasonAddToBlackList:
            hangupReasonString =@"已被对方加入黑名单";
            break;
        default:
            hangupReasonString = [self getGeneralReadableString:hangupReason];
            break;
    }
    return hangupReasonString;
}
- (NSString *)getGeneralReadableString:(RCCallDisconnectReason)hangupReason {
    NSString *hangupReasonString = nil;
    switch (hangupReason) {
        case RCCallDisconnectReasonCancel:
            hangupReasonString =@"已取消";
            break;
        case RCCallDisconnectReasonReject:
            hangupReasonString =@"已拒绝";
            break;
        case RCCallDisconnectReasonHangup:
            hangupReasonString =@"已挂断";
            break;
        case RCCallDisconnectReasonRemoteCancel:
            hangupReasonString =@"对方已取消";
            break;
        case RCCallDisconnectReasonRemoteReject:
            hangupReasonString =@"对方已拒绝";
            break;
        case RCCallDisconnectReasonRemoteHangup:
            hangupReasonString =@"对方已挂断";
            break;
        case RCCallDisconnectReasonRemoteBusyLine:
            hangupReasonString =@"对方忙";
            break;
        case RCCallDisconnectReasonRemoteNoResponse:
            hangupReasonString = @"对方未接听";
            break;
        case RCCallDisconnectReasonAcceptByOtherClient:
            hangupReasonString =@"己方其他端已接听";
            break;
        case RCCallDisconnectReasonKickedByServer:
            hangupReasonString =@"已被禁止通话";
            break;
        case RCCallDisconnectReasonMediaServerClosed:
        case RCCallDisconnectReasonRemoteEngineUnsupported:
            hangupReasonString =@"音视频服务已关闭";
            break;
        default:
            break;
    }
    return hangupReasonString;
}

//"VoIPCallHasCancel"="已取消";
//"VoIPCallHasReject"="已拒绝";
//"VoIPCallHasHangup"="已挂断";
//"VoIPCallBusyLine"="己方忙";
//"VoIPCallNoResponse"="未接听";
//"VoIPCallEngineUnsupport"="己方不支持当前引擎";
//"VoIPCallLocalNetworkError"="本地网络错误";
//"VoIPCallLocalResourceError"="己方获取媒体资源失败";
//"VoIPCallLocalPublishError"="己方发布资源失败";
//"VoIPCallLocalSubscribeError"="己方订阅资源失败";
//"VoIPCallLocalKickedByOtherCallError"="己方其他端已加入新通话";
//"VoIPCallLocalInOtherCallError"="己方其他端已在通话中";
//"VoIPCallLocalKickedByServer"="己方已被禁止通话";
//"VoIPCallLocalAcceptSystemCall"="己方已接听系统来电";
//"VoIPCallRemoteCancel"="对方已取消";
//"VoIPCallRemoteReject"="对方已拒绝";
//"VoIPCallRemoteHangup"="对方已挂断";
//"VoIPCallRemoteBusyLine"="对方忙";
//"VoIPCallRemoteNoResponse"="对方未接听";
//"VoIPCallRemoteEngineUnsupport"="对方不支持当前引擎";
//"VoIPCallRemoteNetworkError"="对方网络错误";
//"VoIPCallRemoteResourceError"="对方获取媒体资源失败";
//"VoIPCallRemotePublishError"="对方发布资源失败";
//"VoIPCallRemoteSubscribeError"="对方订阅资源失败";
//"VoIPCallRemoteKickedByOtherCallError"="对方其他端已加入新通话";
//"VoIPCallRemoteInOtherCallError"="己方其他端已在通话中";
//"VoIPCallRemoteKickedByServer"="对方已被禁止通话";
//"VoIPCallRemoteAcceptSystemCall"="对方已接听系统来电";
//"VoIPCallAcceptByOtherClient"="己方其他端已接听";
//"VoIPCallHangupByOtherClient"="己方其他端已挂断";
//"VoIP_Rejected_By_Blacklist"="已被对方加入黑名单";
//"VoIPCallMediaServerClosed"="音视频服务已关闭";
//转换成时分秒

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (UIImageView *)iconImage {
    if (!_iconImage) {
        _iconImage = [[UIImageView alloc] initWithImage:IMAGE(@"电话icon-1")];
    }
    return _iconImage;
}


@end
