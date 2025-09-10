//
//  EMOChatVoiceCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOChatVoiceCell.h"


@interface EMOChatVoiceCell ()

@property (nonatomic, strong) EMOChatModel   * model;
@property (nonatomic, strong) NSMutableArray   * animArr;

@end

@implementation EMOChatVoiceCell

- (NSMutableArray *)animArr{
    if (!_animArr) {
        _animArr = @[].mutableCopy;
    }
    return _animArr;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        
        [self.voiceBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.mas_equalTo(0);
            make.width.mas_equalTo(70);
        }];
          
        [self.unRedLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.view.mas_right).offset(0);
            make.bottom.mas_equalTo(0);
            make.top.mas_equalTo(self.view.mas_bottom);
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(60);
            make.bottom.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(70, 40));
        }];
        
        [self.voiceBtn addTarget:self action:@selector(playVoiceAction) forControlEvents:UIControlEventTouchUpInside];    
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

    _model = model;
    
    RCMessage *msg = model.msg;
    
    
    RCVoiceMessage * content =(RCVoiceMessage *)msg.content;
    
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
    CGFloat width = content.duration*1.8  + 70;
        
    [self.voiceBtn mas_updateConstraints:^(MASConstraintMaker *make) {
        make.width.mas_equalTo(width);
    }];
    
    self.voiceLab.text = FORMAT(@"%d''",content.duration);


    
    if (msg.receivedStatus==ReceivedStatus_LISTENED) {
        self.unRedLab.text = @"已读";
    }


    if (msg.sentStatus == SentStatus_FAILED || model.type == 1) {
        self.unRedLab.text = @"发送失败";
    }
    
    if ([self.unRedLab.text isEqualToString:@"已读"]) {
        self.unRedLab.textColor = FCOLOR(@"#929292");
    }else{
        self.unRedLab.textColor = FCOLOR(@"#8886FF");
    }
}

- (void)playVoiceAction{
    
    if (self.message.messageDirection==MessageDirection_RECEIVE)
    {
        [[RCCoreClient sharedCoreClient] setMessageReceivedStatus:self.message.messageId
                                                 receivedStatus:ReceivedStatus_LISTENED];
        [[RCCoreClient sharedCoreClient] sendReadReceiptMessage:ConversationType_PRIVATE targetId:self.message.targetId time:self.message.sentTime success:^{
            
        } error:^(RCErrorCode nErrorCode) {
            
        }];

    }

    RCVoiceMessage * content =(RCVoiceMessage *)self.message.content;

    
    [self.animArr removeAllObjects];
    
    if (self.message.messageDirection==MessageDirection_SEND)
    {
        [self.animArr addObject:IMAGE(@"EMO_mess_15_1") ];
        [self.animArr addObject:IMAGE(@"EMO_mess_15_2") ];
        [self.animArr addObject:IMAGE(@"EMO_mess_15_3") ];
    }else{
        [self.animArr addObject:IMAGE(@"EMO_mess_14_1") ];
        [self.animArr addObject:IMAGE(@"EMO_mess_14_2") ];
        [self.animArr addObject:IMAGE(@"EMO_mess_14_3") ];
    }

            
        if ([[EMORecordPlayManager instance] isPlaying]) {
            [self.voiceImg EMO_stopAnimation];
            [[EMORecordPlayManager instance] stop];
            [EMORecordPlayManager instance].imgView = nil;
            return;
        }
        
        MJWeakSelf
        [EMORecordPlayManager instance].imgView = self.voiceImg;

        
        [[EMORecordPlayManager instance] playWithUrlStr:content.wavAudioData success:^(BOOL success) {
            [weakSelf.voiceImg EMO_startAnimation:1.5 images:weakSelf.animArr count:0];
        } complete:^(NSError * _Nonnull error) {
            [weakSelf.voiceImg EMO_stopAnimation];
        }];
    
}

- (void)dealloc
{
    [self.voiceImg EMO_stopAnimation];
    [[EMORecordPlayManager instance] stop];
    [EMORecordPlayManager instance].imgView = nil;
}


- (void)makeConstraints:(BOOL)isSelf{
    if (isSelf) {
        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
        self.unRedLab.hidden = NO;
        self.voiceImg.image = IMAGE(@"EMO_mess_15_3");
        self.view.backgroundColor = FCOLOR(@"#8886F7");
        self.voiceLab.textColor = FCOLOR(@"#ffffff");
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-60);
            make.bottom.mas_equalTo(-20);
            make.height.mas_equalTo(40);
        }];

        [self.voiceImg mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-7);
            make.centerY.mas_equalTo(0);
        }];
        
        [self.voiceLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.centerY.mas_equalTo(0);
        }];
        
    }else{
        
        self.unRedLab.hidden = YES;
        self.voiceImg.image = IMAGE(@"EMO_mess_14_3");
        self.view.backgroundColor = FCOLOR(@"#ffffff");
        self.voiceLab.textColor = FCOLOR(@"#8886F7");
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(60);
            make.bottom.mas_equalTo(-10);
            make.height.mas_equalTo(40);
        }];
        
        [self.voiceImg mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(7);
            make.centerY.mas_equalTo(0);
        }];
        
        [self.voiceLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-16);
            make.centerY.mas_equalTo(0);
        }];
    }
}

@end
