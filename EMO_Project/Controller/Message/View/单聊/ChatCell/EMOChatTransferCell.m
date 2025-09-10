//
//  EMOChatTransferCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/5.
//

#import "EMOChatTransferCell.h"

@interface EMOChatTransferCell ()

/** <#statements#>  */
@property (nonatomic, strong) UILabel   * priceLab;

@end

@implementation EMOChatTransferCell


- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        
        [self.unRedLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.view.mas_right).offset(0);
            make.bottom.mas_equalTo(0);
            make.top.mas_equalTo(self.view.mas_bottom);
        }];
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_mess_20")];
        [self.view addSubview:imgView];
        
        _priceLab = [UILabel labelWithText:@"100币" font:PFSCBold(14) textColor:@"#ffffff" textAlignment:0];
        [self.view addSubview:_priceLab];
        
        UILabel *titleLab = [UILabel labelWithText:@"转账成功" font:PFSCBold(10) textColor:@"#ffffff" textAlignment:0];
        [self.view addSubview:titleLab];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(6);
            make.size.mas_equalTo(SIZE(30, 30));
            make.centerY.mas_equalTo(0);
        }];
        
        [_priceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(imgView.mas_right).offset(7);
            make.top.mas_equalTo(4);
        }];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(imgView.mas_right).offset(7);
            make.bottom.mas_equalTo(imgView);
        }];
        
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

    EMOTransferMessage * content =(EMOTransferMessage *)msg.content;
    
    EMOChatMessageModel * extraModel =[EMOChatMessageModel mj_objectWithKeyValues:[msg.extra mj_JSONData]];
    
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

    _priceLab.text = FORMAT(@"%@币",content.content);
    
    self.unRedLab.text = msg.sentStatus==SentStatus_READ?@"已读":@"未读";

    if (self.time != 0) {

        time_t currentDate = msg.sentTime;

        if (self.time >= currentDate) {
            self.unRedLab.text = FORMAT(@"已读");
        }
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

- (void)makeConstraints:(BOOL)isSelf{
    
    self.view.backgroundColor = FCOLOR(@"#FFA96C");

    if (isSelf) {
        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
        self.unRedLab.hidden = NO;
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-60);
            make.size.mas_equalTo(SIZE(155, 43));
            make.bottom.mas_equalTo(-20);
        }];

        
    }else{
                
        self.unRedLab.hidden = YES;

        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(60);
            make.size.mas_equalTo(SIZE(155, 43));
            make.bottom.mas_equalTo(-10);
        }];
        
    }
    
}


@end
