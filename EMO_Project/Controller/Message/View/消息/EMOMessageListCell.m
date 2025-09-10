//
//  EMOMessageListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOMessageListCell.h"

#import "EMOTransferMessage.h"

#import "EMOTalkMessage.h"
#import "EMOBlackMessage.h"


@interface EMOMessageListCell ()


@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UILabel * timeLab;

@property(nonatomic,strong)UILabel * numLab;

///** 会话数据 */
//@property (nonatomic, strong) RCConversation   * conversation;

@end

@implementation EMOMessageListCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = KClearColor;
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        [self setupSubViews];
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(onUserInfoUpdate:)
                                                     name:RCKitDispatchUserInfoUpdateNotification
                                                   object:nil];
    }
    return self;
}
- (void)onUserInfoUpdate:(NSNotification *)notification
{
    NSDictionary *userInfoDic = notification.object;

    NSLog(@"_获取到用户信息List1__%@",userInfoDic);

    if ([self.contentModel isMemberOfClass:[RCConversation class]])
    {
        RCConversation   * conversation =(RCConversation *)self.contentModel;

        NSLog(@"++++用户信息+++%@------%@",conversation.senderUserId,userInfoDic[@"userId"]);
        if ([conversation.senderUserId isEqualToString:userInfoDic[@"userId"]])
        {
            [self updateUserInfoUI:userInfoDic[@"userInfo"]];
        }
    }
}
- (void)updateUserInfoUI:(RCUserInfo *)userInfo {
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        if (userInfo.portraitUri.length > 0) {
            [weakSelf.iconImgView setImageURL:[NSURL URLWithString:userInfo.portraitUri]];
        }
        [weakSelf.titleLab setText:[RCKitUtility getDisplayName:userInfo]];
    });
}


- (void)setContentModel:(id)contentModel
{
    _contentModel=contentModel;
    
    [self setupViewsLayout];
    if ([contentModel isMemberOfClass:[EMOChatMessageModel class]])
    {
        EMOChatMessageModel * contentStr=(EMOChatMessageModel *)contentModel;
        [self.iconImgView setImage:IMAGE(contentStr.content)];
        self.titleLab.text=contentStr.content;
        if ([contentStr.content isEqualToString:@"新用户推荐"])
        {
            [self.numLab setHidden:YES];
        }
        [self.contentLab setHidden:YES];

        self.titleLab.sd_resetLayout
        .centerYEqualToView(self.iconImgView)
        .leftSpaceToView(self.iconImgView, 7)
        .heightRatioToView(self.iconImgView, .5);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];

    }else if ([contentModel isMemberOfClass:[RCConversation class]])
    {
        [self.contentLab setHidden:NO];

        RCConversation   * conversation =(RCConversation *)contentModel;
        
        self.numLab.text = FORMAT(@"%d",conversation.unreadMessageCount);
        self.numLab.hidden = !conversation.unreadMessageCount;
//        RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:conversation.targetId];
        RCUserInfo * userInfo =[RCUserInfoCacheManager.sharedManager getUserInfo:conversation.targetId];

        NSLog(@"_获取到用户信息List2__%@——————%@",conversation.targetId,userInfo.name);

        if (userInfo) {
            self.titleLab.text = userInfo.name;
            [self.iconImgView emo_AFImage:userInfo.portraitUri placehoderImage:DEFAULT_USERHEAD];
        }
        
        if (conversation.sentStatus == SentStatus_FAILED) {
            self.contentLab.text = @"[消息发送失败]";
        }else{
            self.contentLab.text = [self bindlastMessage:conversation];
        }
        NSTimeInterval timeInterval = conversation.sentTime/1000;

        self.timeLab.text = [NSDate convertConversationTime:timeInterval];

    }
}
- (void)setOrderNum:(NSInteger)orderNum
{
    self.numLab.text=IntToString(orderNum);
    if (orderNum==0)
    {
        self.numLab.hidden=YES;
    }else
    {
        self.numLab.hidden=NO;
    }
}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    [self setupViewsLayout];

    if (self.sd_indexPath.row==0)
    {
        [self.iconImgView setImage:IMAGE(@"新用户推荐")];
        self.titleLab.text=@"新用户推荐";
        self.contentLab.text=@"";
        //[self.numLab setHidden:YES];
        //[self.tagLab setHidden:YES];
    }else
    {
        [self.iconImgView setImage:IMAGE(@"接单中心")];
        self.titleLab.text=@"接单中心";
        self.contentLab.text=@"";
    }
}
//- (void)setConversation:(RCConversation *)conversation{
//    [self setupViewsLayout];
//
//    _conversation = conversation;
//
//
//}
- (NSString *)bindlastMessage:(RCConversation *)conversation{
    
    RCMessageContent *elem = conversation.lastestMessage;
    if ([elem isMemberOfClass:[RCTextMessage class]]) {
        
        RCTextMessage * text =(RCTextMessage *)elem;
        return text.content;
        
    }else if ([elem isMemberOfClass:[RCImageMessage class]]) {
        
        return @"[图片]";
        
    }else if ([elem isMemberOfClass:[RCVoiceMessage class]]) {
        return @"[语音]";
    }
    else if ([elem isMemberOfClass:[EMOGiftMessage class]]){
        return @"[表情]";
    }
    else if ([elem isMemberOfClass:[EMOTransferMessage class]]){
        return @"[转账]";
    }
    else if ([elem isMemberOfClass:[EMOTalkMessage class]]){
        return @"[语音通话]";
    }
    else if ([elem isMemberOfClass:[RCCallSummaryMessage class]]){
        return @"[语音通话]";
    }
    else if ([elem isMemberOfClass:[EMOBlackMessage class]]){
        return @"[黑名单提醒]";
    }
    
    return @"";
}

-(void)setupSubViews
{
    
//    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mymessagecellbk")];
    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mymenucell2")];
    imgView.contentMode = UIViewContentModeScaleToFill;
    [self.contentView addSubview:imgView];

    imgView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(5, 16, 5, 16));

    [self.contentView addSubview:self.iconImgView];
    [self.contentView addSubview:self.titleLab];
    [self.contentView addSubview:self.contentLab];
    [self.contentView addSubview:self.numLab];
    [self.contentView addSubview:self.timeLab];
//    [self.contentView addSubview:self.lineView];

}
-(void)setupViewsLayout
{
    self.iconImgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 26)
    .centerYEqualToView(self.contentView)
    .heightIs(44)
    .widthEqualToHeight();
    
    self.iconImgView.cornerRadius=22;
    
    
    self.titleLab.sd_resetLayout
    .topEqualToView(self.iconImgView)
    .leftSpaceToView(self.iconImgView, 10)
    .heightRatioToView(self.iconImgView, .5);
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    self.contentLab.sd_resetLayout
    .bottomEqualToView(self.iconImgView)
    .leftSpaceToView(self.iconImgView, 10)
    .heightRatioToView(self.iconImgView, .5);
    [self.contentLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W-100];



    self.timeLab.sd_resetLayout
    .rightSpaceToView(self.contentView, 26)
    .topEqualToView(self.iconImgView)
    .heightIs(20);
    [self.timeLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];

    self.numLab.sd_resetLayout
    .rightSpaceToView(self.contentView, 26)
    .centerYEqualToView(self.contentLab)
    .heightIs(20)
    .widthIs(20);
    self.numLab.circle=YES;

//    self.lineView.sd_resetLayout
//    .rightSpaceToView(self.contentView, 0)
//    .leftSpaceToView(self.contentView, 0)
//    .bottomEqualToView(self.contentView)
//    .heightIs(.5);

}

#pragma mark lazy

//- (UIView *)lineView
//{
//    if (!_lineView)
//    {
//        _lineView=[UIView new];
//        _lineView.backgroundColor=FCOLOR(@"#F6F7F9");
//    }
//    return _lineView;
//}
//
- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _iconImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#BBBBBB" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}
- (UILabel *)numLab
{
    if (!_numLab)
    {
        _numLab=[UILabel labelWithFont:PFSCRegular(10) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _numLab.backgroundColor=RedColor;
    }
    return _numLab;
}
- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#BBBBBB" textAlignment:NSTextAlignmentRight];
    }
    return _timeLab;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
