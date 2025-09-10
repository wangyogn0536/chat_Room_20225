//
//  EMOSingleChatVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOSingleChatVC.h"
#import "EMOSingleChatVC+EMOChat.h"
#import "EMOSingleChatVC+EMOTool.h"
#import "EMOReportController.h"

#import "EMOChatTitleCell.h"
#import "EMOChatImageCell.h"
#import "EMOChatVoiceCell.h"
#import "EMOChatTimeCell.h"
#import "EMOBaseChatCell.h"
#import "EMOChatFaceCell.h"
#import "EMOChatBlackCell.h"
#import "EMOChatTransferCell.h"
#import "EMOChatTalkCell.h"
#import "EMOChatUserGiftCell.h"
#import "EMOChatGiftRecordCell.h"
#import "EMGiftRecordMessage.h"

#import "EMOEmoReceiveViewController.h"

#import "IQKeyboardManager.h"

#import "EMOOrderShowView.h"
#import "EMOSKillShowView.h"
#import "EMOBlackMessage.h"


@interface EMOSingleChatVC ()<UITableViewDelegate,UITableViewDataSource,UITextViewDelegate,EMOGiftViewDelegate>

@property (weak, nonatomic) IBOutlet UIView *focuView;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cons_h;

@property (nonatomic, assign) NSInteger    time;


@property (nonatomic, assign) BOOL    is_follow;
@property (nonatomic, assign) BOOL    is_lahei;

@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cons_bottom;
@property (weak, nonatomic) IBOutlet UIView *bottomView;

@property (nonatomic, strong) NSMutableArray *  skillArray;


@property (nonatomic, strong) EMOOrderShowView *  orderView;

@property (nonatomic, strong) EMOSKillShowView *  skillView;

@end

@implementation EMOSingleChatVC


- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self getUserDetailRequest];

    if (!self.isRoomCome) {
        [[IQKeyboardManager sharedManager] setEnable:NO];
    }
}

- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
    if (!_isRoomCome) {
        EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventMessageRead, @{});
        [[IQKeyboardManager sharedManager] setEnable:YES];
    }
}
- (void)backBtnClick
{
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:[EMOEmoReceiveViewController class]]) {
           [self.navigationController popToViewController:controller animated:YES];
           return;
        }
    }
    [self.navigationController popViewControllerAnimated:YES];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    
    RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:self.user_id];
    self.title=userInfo.name;

    // Do any additional setup after loading the view from its nib.
    self.oldMsgId=-1;
    self.fd_prefersNavigationBarHidden = NO;
    self.view.backgroundColor = FCOLOR(@"#F7F7F7");

    self.focuView.backgroundColor = UIColor.clearColor;
    
    self.focuView.hidden = YES;
    
    [self.view sendSubviewToBack:self.tbView];
    self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(0);
        make.bottom.mas_equalTo(self.bottomView.mas_top);
    }];
    self.tbView.backgroundColor = FCOLOR(@"#F7F7F7");
    self.textView.placeholder = @"说点什么吧~";
    self.textView.placeholderColor = FCOLOR(@"#A0A0A0");
    self.textView.delegate = self;
    self.textView.enablesReturnKeyAutomatically = YES;
    self.textView.returnKeyType = UIReturnKeySend;
    self.textView.enablesReturnKeyAutomatically = YES;
    
    self.recordBtn.hidden = YES;
    
    [self toDoRecord];
    
    [self.tbView registerCellClass:@"EMOChatTitleCell"];
    [self.tbView registerCellClass:@"EMOChatImageCell"];
    [self.tbView registerCellClass:@"EMOChatVoiceCell"];
    [self.tbView registerCellClass:@"EMOChatTimeCell"];
    [self.tbView registerCellClass:@"EMOChatFaceCell"];
    [self.tbView registerCellClass:@"EMOChatUserGiftCell"];
    [self.tbView registerCellClass:@"EMOChatTransferCell"];
    [self.tbView registerCellNib:@"EMOChatBlackCell"];
    [self.tbView registerCellClass:@"EMOChatTalkCell"];
    [self.tbView registerCellClass:@"EMOChatGiftRecordCell"];

    
    [self.view addSubview:self.skillView];
    [self.view addSubview:self.orderView];

    [self.skillView setHidden:YES];
    [self.orderView setHidden:YES];
    [self headerRefreshAction];
    
    [self EMOAddNotifiCationEvent];

    UIButton* menuBtn= [UIButton buttonWithImage:@"EMO_menu_btn"];
    [menuBtn addTarget:self action:@selector(menuClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:menuBtn];
 
    if (!self.isRoomCome) {
        [self registerForKeyboardNotifications];
    }
    WS(weakSelf);
    [[RCCoreClient sharedCoreClient] getBlacklistStatus:self.user_id success:^(int bizStatus) {
        if (bizStatus==0)
        {
            weakSelf.is_lahei=1;
        }else
        {
            weakSelf.is_lahei=0;
        }
    } error:^(RCErrorCode status) {
        
    }];
    [self requestUserInfo];

    [self getUserFollow];
}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{

    if (event == EMOActionEventNewMessage) {
        RCMessage *msg = param[@"msg"];
        if (![msg.targetId isEqualToString:self.user_id]) {
            return;
        }
        self.lastMsg = msg;
        
        [self sendMessageReadStatus];
        [self handlerChatMessage:msg shouldRefresh:NO image:nil isNewMsg:YES];
        
    }else if (event == EMOActionEventMessageRead){
        
        NSString *user = param[@"user_id"];

        if ([user isEqualToString:self.user_id ]) {
            _time = [param[@"time"] longValue];
        }
        
        [self.tbView reloadData];

    }else if (event == EMOActionEventMesasgeBlack){
        
        RCMessage *msg = param[@"msg"];
        self.lastMsg = msg;
        
        [self handlerChatMessage:msg shouldRefresh:NO image:nil isNewMsg:YES];

        EMOBlackMessage * blackMsg =[EMOBlackMessage messageWithContent:@""];
        RCMessage * balckMessage=[[RCCoreClient sharedCoreClient] insertOutgoingMessage:ConversationType_PRIVATE targetId:self.user_id sentStatus:SentStatus_SENT content:blackMsg sentTime:msg.sentTime];

        
        [self handlerChatMessage:balckMessage shouldRefresh:NO image:nil isNewMsg:YES];


//        if (![msg.content isMemberOfClass:[EMOBlackMessage class]])
//        {
//
//            [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:self.user_id content:message pushContent:@"" succ:^(long messageId) {
//            }];
//        }
    }else if (event==EMOActionEventMesasgeOrderRefresh)
    {
        RCMessage *msg = param[@"msg"];
        if ([msg.senderUserId isEqualToString:self.user_id]) {
            
            [self getUserDetailRequest];
        }
    }else if (event==EMOActionEventChatTopUp)
    {
        [self.giftsView closeView];
        
        UIViewController *vc = [NSClassFromString(@"EMOMainWalletVC") new];
        [self.navigationController pushViewController:vc animated:YES];

    }else if (event==EMOActionEventMesasgeFail)
    {
        RCMessage *tempMessage = param[@"msg"];

        self.lastMsg = tempMessage;
        self.lastMineMsgTimestamp=tempMessage.sentTime;
        self.isSend=YES;
        [self handlerChatMessage:tempMessage shouldRefresh:NO image:nil isNewMsg:YES];
    }

}
-(void)refreshAction
{
    WS(weakSelf);
    NSArray *history = [[RCCoreClient sharedCoreClient]
           getHistoryMessages:ConversationType_PRIVATE
           targetId:self.user_id
           oldestMessageId:self.oldMsgId
           count:20];

    if (history.count > 0)
    {
        [weakSelf updateConversation:history isRefresh:YES callBack:^{

            if (!weakSelf.lastMsg) {

                if (self.dataArr.count) {
                    [weakSelf.tbView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:weakSelf.dataArr.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:NO];
                }
            }

            RCMessage *oldMsg =history.lastObject;
            weakSelf.oldMsgId=oldMsg.messageId;
            weakSelf.lastMsg = history.firstObject;
            [weakSelf sendMessageReadStatus];

        }];

    }
    if (history.count<20)
    {
        [self.tbView.mj_header setHidden:YES];
    }else
    {
        [self.tbView.mj_header setHidden:NO];
    }

    [self.tbView.mj_header endRefreshing];

    self.lastMineMsgTimestamp=[self getMineLastMessageTime];
    
    self.isSend =[NSDate checkTheDateIsTaday:self.lastMineMsgTimestamp];
    
}

- (void)headerRefreshAction{
    
    [self refreshAction];
}

-(long long)getMineLastMessageTime
{
    long long time=0;
    
    for (EMOChatModel *model  in self.dataArr) {
        if (model.msg)
        {
            if (model.msg.messageDirection==MessageDirection_SEND)
            {
                time =model.msg.sentTime;
                break;
            }
        }
    }
    return time;
}


- (void) registerForKeyboardNotifications{

    [NOTIFICATIONCENTER addObserver:self selector:@selector(keyboardWasShown:) name:UIKeyboardWillShowNotification object:nil];
    [NOTIFICATIONCENTER addObserver:self selector:@selector(keyboardWasHidden:) name:UIKeyboardWillHideNotification object:nil];
}


- (void) keyboardWasShown:(NSNotification *) notif{

    CGRect rect = [notif.userInfo[UIKeyboardFrameEndUserInfoKey] CGRectValue];
    double duration = [notif.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];

    [UIView animateWithDuration:duration animations:^{
        
        [self.bottomView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-rect.size.height);
        }];
        
        [self.tbView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-rect.size.height-54);
        }];
        [self.view layoutIfNeeded];
    }];
    
    if (self.dataArr.count > 0) {
        [self.tbView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataArr.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:NO];
    }

}

- (void) keyboardWasHidden:(NSNotification *) notif{

    double duration = [notif.userInfo[UIKeyboardAnimationDurationUserInfoKey] doubleValue];

    [UIView animateWithDuration:duration animations:^{
        
        [self.bottomView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-kTabBottomHeight);
        }];
        
        [self.tbView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-kTabBottomHeight-54);
        }];
        [self.view layoutIfNeeded];
    }];
    
    if (self.dataArr.count > 0) {
        [self.tbView scrollToRowAtIndexPath:[NSIndexPath indexPathForRow:self.dataArr.count - 1 inSection:0] atScrollPosition:UITableViewScrollPositionBottom animated:NO];
    }
    
}


- (void)menuClick{
    
    NSMutableArray *titles = @[@"个人主页"].mutableCopy;

    [titles addObject:@"举报"];
    
    if (self.is_lahei) {
        [titles addObject:@"移出黑名单"];
    }else{
        [titles addObject:@"拉黑"];
    }
    WeakSelf
    EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:titles cancelTitle:@"取消" selectedBlock:^(NSString *title) {
        [weakSelf action:title];
    } cancelBlock:^{ }];
    optionsView.backgroundColor=FCOLOR(@"#242237");
    optionsView.color=FCOLOR(@"#ffffff");

    [RootVC.view addSubview:optionsView];
}


- (void)action:(NSString *)title{
    if ([title isEqualToString:@"移出黑名单"]) {
        [self removeBlackRequest];
    }else if ([title isEqualToString:@"拉黑"]){
        WS(weakSelf);
        [EMOCommenMethods showAlertTitle:@"提示" message:@"加入黑名单后，你将不再收到对方消息也无法关注对方，并且你们相互看不到对方所有动态" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{} sureBlock:^{
            [weakSelf joinBlackRequest];
            
        }];
    }else if ([title isEqualToString:@"举报"]){
        
        EMOReportController *vc = EMOReportController.new;
        vc.titleStr = @"举报";
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }else if ([title isEqualToString:@"个人主页"]){
        
        NSString *user_id =[EMOAPPTool chatToUserID:self.user_id];

        EMOUserDetailController *vc = [EMOUserDetailController new];
        vc.user_id = [user_id integerValue];
        [self.navigationController pushViewController:vc animated:YES];
        
    }
}

- (void)removeBlackRequest{
    
    [EMOHUDManager.shareInstance show];
    WS(weakSelf);

    [[RCCoreClient sharedCoreClient] removeFromBlacklist:self.user_id success:^{
        [EMOHUDManager.shareInstance hide];
        weakSelf.is_lahei = 0;

        HUD(@"移除黑名单成功");
    } error:^(RCErrorCode status) {
        [EMOHUDManager.shareInstance hide];

    }];
}

- (void)joinBlackRequest{
    WS(weakSelf);
    [[RCCoreClient sharedCoreClient] addToBlacklist:self.user_id success:^{
        [EMOHUDManager.shareInstance hide];
        weakSelf.is_lahei=1;

        [[RCCoreClient sharedCoreClient] removeConversation:ConversationType_PRIVATE targetId:self.user_id];
        HUD(@"加入黑名单成功");
        if (weakSelf.is_follow)
        {
            [weakSelf changeUserFollow];
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.navigationController popViewControllerAnimated:YES];
        });
    } error:^(RCErrorCode status) {
        [EMOHUDManager.shareInstance hide];

    }];
    
}
- (void)getUserFollow
{
    WS(weakSelf);

    [EMONetWork emo_get:api_user_is_follow param:@{@"user_id":[EMOAPPTool chatToUserID:self.user_id]} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            weakSelf.is_follow = [response.data[@"is_follow"] boolValue];
        }
    }];
    
}

-(void)changeUserFollow
{
    WS(weakSelf);

    [EMONetWork emo_post:api_follower_operate param:@{@"user_id":[EMOAPPTool chatToUserID:self.user_id]} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
        weakSelf.is_follow = [response.data[@"is_follow"] boolValue];
        }
    }];

}

- (void)getUserDetailRequest{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_verify_order_skill_list param:@{@"play_user_id":[EMOAPPTool chatToUserID:self.user_id]} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
           NSArray * datas= [EMOSkillModel mj_objectArrayWithKeyValuesArray:response.data[@"skills"]];

            weakSelf.skillArray=[NSMutableArray arrayWithArray:datas];
            if (!CheckDictNull(response.data[@"user_info"]))
            {
                NSString * nickNameStr =FORMAT(@"%@",response.data[@"user_info"][@"nickname"]);
                NSString * avatarStr =FORMAT(@"%@",response.data[@"user_info"][@"avatar"]);
                dispatch_async(dispatch_get_main_queue(), ^{
                    weakSelf.navigationItem.title = nickNameStr;
                });
                RCUserInfo *user = [[RCUserInfo alloc] initWithUserId:weakSelf.user_id name:nickNameStr portrait:avatarStr];
                [[RCUserInfoCacheManager sharedManager] updateUserInfo:user forUserId:weakSelf.user_id];
            }

            if (!weakSelf.isRoomCome) {
                [weakSelf getUserOrderRequest];
            }
        }
        
    }];
}
- (void)getUserOrderRequest{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_playwith_get_last_order param:@{@"last_user_id":[EMOAPPTool chatToUserID:self.user_id]} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){
            weakSelf.orderModel = [EMOOrderModel mj_objectWithKeyValues:response.data];
        }else
        {
            weakSelf.orderModel=nil;
        }
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf changeCurrentVCStatus];
        });

    }];
}

-(void)uploadTagMessage
{
    if (self.isSend)
    {
        return;
    }
    
    WS(weakSelf);
    [EMONetWork emo_get:api_playwith_callback_chat param:@{@"chat_key":FORMAT(@"%@_%@_%ld",KIFISNULLRTZERO(self.recommentId),[EMOAPPTool chatToUserID:self.user_id],USER.info.user_id)} succ:^(EMOResponse * _Nonnull response) {
    }];
}

-(void)changeCurrentVCStatus
{
    if (self.orderModel)
    {
        [self.skillView setHidden:YES];
        [self.orderView setHidden:NO];

        self.orderView.dataModel=self.orderModel;
        
        self.tbView.contentInset = UIEdgeInsetsMake(290, 0, 0, 0);
        
    }else
    {
        if (!CheckArrayNull(self.skillArray))
        {
            [self.orderView setHidden:YES];
            [self.skillView setHidden:NO];
            self.skillView.dataArray=self.skillArray.mutableCopy;
            self.tbView.contentInset = UIEdgeInsetsMake(125, 0, 0, 0);
        }else
        {
            [self.orderView setHidden:YES];
            [self.skillView setHidden:YES];
            self.tbView.contentInset = UIEdgeInsetsMake(0, 0, 0, 0);
        }
    }
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    if (sender.tag == 1) { // 关注
        
        NSString *user_id = [self.user_id stringByReplacingOccurrencesOfString:USER.info.im_config.prefix withString:@""];
        if (user_id == nil) {
            HUD(@"用户id为空");
            return;
        }
        WS(weakSelf);
        [EMONetWork emo_post:api_follower_operate param:@{@"user_id":user_id} succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc&&!CheckDictNull(response.data)) {
                weakSelf.is_follow = [response.data[@"is_follow"] boolValue];

                if (weakSelf.is_follow) {

                    weakSelf.focuView.hidden = YES;
                    weakSelf.tbView.contentInset = UIEdgeInsetsMake(0, 0, 0, 0);
                                
                }else{

                    weakSelf.focuView.hidden = NO;
                    weakSelf.tbView.contentInset = UIEdgeInsetsMake(80, 0, 0, 0);
                    
                }

                HUD(@"关注成功，快让Ta也关注你成为好友吧~");
            }
        }];
        
    }else if (sender.tag ==2){ // 删除

        self.focuView.hidden = YES;
        self.tbView.contentInset = UIEdgeInsetsMake(0, 0, 0, 0);
    }
    
}



#pragma mark TableViewDataSource
- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    EMOBaseChatCell *cell;
    
    EMOChatModel *model = self.dataArr[indexPath.row];
    
    if (model.isDate) {
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatTimeCell" forIndexPath:indexPath];
        
    }else if ([model.msg.objectName isEqualToString:@"RC:TxtMsg"]){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatTitleCell" forIndexPath:indexPath];

    }else if ([model.msg.objectName isEqualToString:@"RC:ImgMsg"]){

        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatImageCell" forIndexPath:indexPath];

    }else if ([model.msg.objectName isEqualToString:@"RC:VcMsg"]){

        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatVoiceCell" forIndexPath:indexPath];

    }else if ([model.msg.objectName isEqualToString:@"Gif"]){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatFaceCell" forIndexPath:indexPath];

    }else if ([model.msg.objectName isEqualToString:@"Gift"]){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatUserGiftCell" forIndexPath:indexPath];

    }else if ([model.msg.objectName isEqualToString:@"Transfer"]){

        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatTransferCell" forIndexPath:indexPath];
    }else if ([model.msg.objectName isEqualToString:@"RC:VCSummary"]){
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatTalkCell" forIndexPath:indexPath];
    }else if ([model.msg.objectName isEqualToString:@"Black"]){
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatBlackCell" forIndexPath:indexPath];
    }else if ([model.msg.objectName isEqualToString:@"GiftRecord"]){
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOChatGiftRecordCell" forIndexPath:indexPath];
    }

    RCMessage *msg = model.msg;

    cell.time   = _time;
    
    [cell cellDataObj:model];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

#pragma mark 语音发送

- (void)sendRecordFile:(NSString *)file duration:(int)duration{
    
    NSURL *url = [NSURL fileURLWithPath:file];

    RCVoiceMessage * voiceMessage =[RCVoiceMessage messageWithAudio:[NSData dataWithContentsOfURL:url] duration:duration];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    messageModel.toUserInfo=self.toUserInfo;
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;

    messageModel.fromUserInfo=userM;
    voiceMessage.extra=[messageModel mj_JSONString];
    
    WS(weakSelf);
    [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:self.user_id content:voiceMessage pushContent:@"您收到一条语音消息" succ:^(long messageId) {
        RCMessage * tempMessage =[[RCCoreClient sharedCoreClient] getMessage:messageId];
        weakSelf.lastMsg = tempMessage;
        [weakSelf uploadTagMessage];
        weakSelf.lastMineMsgTimestamp=tempMessage.sentTime;
        weakSelf.isSend=YES;
        [weakSelf handlerChatMessage:tempMessage shouldRefresh:NO image:nil isNewMsg:YES];
    }];
}

- (BOOL)textView:(UITextView *)textView shouldChangeTextInRange:(NSRange)range replacementText:(NSString *)text{

    if ([text isEqualToString:@"\n"]) {
            [self sendTextClick:textView.text];  //处理键盘的发送事件
            
            textView.text = @"";
            
            return NO; // 不换行
        }else if ([text isEqualToString:@""]) {
            if (textView.text.length > range.location) {
                // 一次性删除 [微笑] 这种表情消息
                if ([textView.text characterAtIndex:range.location] == ']') {
                    NSUInteger location = range.location;
                    NSUInteger length = range.length;
                    int left = 91;     // '[' 对应的ascii码
                    int right = 93;    // ']' 对应的ascii码
                    while (location != 0) {
                        location --;
                        length ++ ;
                        int c = (int)[textView.text characterAtIndex:location];     // 将字符转换成ascii码，复制给int  避免越界
                        if (c == left) {
                            textView.text = [textView.text stringByReplacingCharactersInRange:NSMakeRange(location, length) withString:@""];
                            return NO;
                        }
                        else if (c == right) {
                            return YES;
                        }
                    }
                }
            }
        }
    
    
    return YES;
}
#pragma mark 文本发送

- (void)sendTextClick:(NSString *)text{
    
    RCTextMessage * msg =[RCTextMessage messageWithContent:text];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
//    messageModel.toUserInfo=self.toUserInfo;
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;

    messageModel.fromUserInfo=userM;
    msg.extra=[messageModel mj_JSONString];

    
    WS(weakSelf);
    
    [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:self.user_id content:msg pushContent:text succ:^(long messageId) {
        RCMessage * tempMessage =[[RCCoreClient sharedCoreClient] getMessage:messageId];
        weakSelf.lastMsg = tempMessage;
        [weakSelf uploadTagMessage];
        weakSelf.lastMineMsgTimestamp=tempMessage.sentTime;
        weakSelf.isSend=YES;

        [weakSelf handlerChatMessage:tempMessage shouldRefresh:NO image:nil isNewMsg:YES];

    }];
}


// face im message
- (void)_viewSelect:(id)view index:(NSInteger)index{
    
#pragma mark gif发送

    if (index == 0) {
        
        NSDictionary *giftDic = (NSDictionary *)view;
        BOOL is_game = [giftDic[@"is_game"] boolValue];
        NSString *giftStr = is_game? giftDic[@"resultUrl"] : giftDic[@"gifUrl"];
        
        EMOGiftMessage * msg =[EMOGiftMessage messageWithContent:giftStr];
        EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
        messageModel.toUserInfo=self.toUserInfo;
        EMOUserInfo * userM =[EMOUserInfo new];
        userM.nickname=USER.info.nickname;
        userM.avatar=USER.info.avatar;
        userM.user_id=USER.info.user_id;
        userM.sex=USER.info.sex;

        messageModel.fromUserInfo=userM;
        msg.extra=[messageModel mj_JSONString];

        WS(weakSelf);
        
        [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:self.user_id content:msg pushContent:@"您收到一条表情信息" succ:^(long messageId) {
            RCMessage * tempMessage =[[RCCoreClient sharedCoreClient] getMessage:messageId];
            weakSelf.lastMsg = tempMessage;
            [weakSelf uploadTagMessage];
            weakSelf.lastMineMsgTimestamp=tempMessage.sentTime;
            weakSelf.isSend=YES;

            [weakSelf handlerChatMessage:tempMessage shouldRefresh:NO image:nil isNewMsg:YES];

        }];
        
    }else if (index == 1){ // 添加表情
        
        NSString *emoji = (NSString *)view;

        [_textView setText:[_textView.text stringByAppendingString:emoji]];
        
        if(_textView.contentSize.height > 80){
            float offset = _textView.contentSize.height - _textView.frame.size.height;
            [_textView scrollRectToVisible:CGRectMake(0, offset, _textView.frame.size.width, _textView.frame.size.height) animated:YES];
        }
        
        
    }else if (index == 2){ // 删除
        
        [self textView:_textView shouldChangeTextInRange:NSMakeRange(_textView.text.length - 1, 1) replacementText:@""];
        
    }else if(index == 3){ // 发送
        
        if (_textView.text.length == 0) {
            HUD(@"请输入聊天内容");
            return;
        }
        
        [self sendTextClick:_textView.text];
        
        _textView.text = @"";
    }

}
- (EMOBaseGiftView *)giftsView{
    if (!_giftsView) {
        _giftsView = [[EMOBaseGiftView alloc]initWithFrame:self.view.bounds user:[EMOUserInfo new]];
        _giftsView.giftDelegate = self;
    }
    return _giftsView;
}

- (EMORecordShowManager *)voiceRecordCtrl
{
    if (_voiceRecordCtrl == nil) {
        _voiceRecordCtrl = [EMORecordShowManager new];
    }
    return _voiceRecordCtrl;
}

- (EMOOrderShowView *)orderView
{
    if (!_orderView)
    {
        _orderView =[[EMOOrderShowView alloc] initWithFrame:CGRectMake(15, 20, KSCREEN_W-30, 265)];
        WS(weakSelf);
        _orderView.tapActionBlock = ^(NSString * _Nonnull titleStr) {
            [weakSelf orderOperationWith:titleStr orderModel:weakSelf.orderModel];
        };
    }
    return _orderView;
}
- (EMOSKillShowView *)skillView
{
    if (!_skillView)
    {
        _skillView =[[EMOSKillShowView alloc] initWithFrame:CGRectMake(15, 20, KSCREEN_W-30, 103)];
        WS(weakSelf);
        _skillView.tapActionBlock = ^(EMOSkillModel * _Nonnull model) {
            [weakSelf pushWithName:@"EMOGoOrderViewController" params:@{@"model":model,@"userIdStr":[EMOAPPTool chatToUserID:weakSelf.user_id]}];
        };
    }
    return _skillView;
}


-(void)orderOperationWith:(NSString *)titleStr orderModel:(EMOOrderModel *)model
{
    WS(weakSelf);
    if ([titleStr isEqualToString:@"取消订单"])
    {
        [EMOCommenMethods showAlertTitle:@"提示" message:@"是否确定取消订单，取消订单后资金原路返回" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{} sureBlock:^{
            [weakSelf cancleOrder:model.orderId];
        }];

    }else if ([titleStr isEqualToString:@"完成订单"])
    {
        [self finishOrder:model.orderId];
    }else if ([titleStr isEqualToString:@"再来一单"])
    {
        EMOSkillModel * skillModel =[EMOSkillModel new];
        skillModel.name=model.order_title;
        skillModel.unit=model.unit;
        skillModel.skill_id=model.skill_id;
        skillModel.set_price=model.certification_skill_price;

        [weakSelf pushWithName:@"EMOGoOrderViewController" params:@{@"model":skillModel,@"userIdStr":[EMOAPPTool chatToUserID:weakSelf.user_id]}];

    }else if ([titleStr isEqualToString:@"接受订单"])
    {
        [self acceptOrder:model.orderId];

    }else if ([titleStr isEqualToString:@"投诉"])
    {
        [self pushWithName:@"EMOOrderReportViewController" params:@{@"orderId":model.orderId}];
    }
    
}

-(void)cancleOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_cancel_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf getUserDetailRequest];
            [weakSelf sendRefreshMessage];

            HUD(@"订单已取消");
        }
    }];
}
-(void)acceptOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_accept_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf getUserDetailRequest];
            [weakSelf sendRefreshMessage];

            HUD(@"订单已接受");
        }
    }];
}

-(void)finishOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_finish_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf getUserDetailRequest];
            [weakSelf sendRefreshMessage];
            HUD(@"订单已完成");
        }
    }];
}
-(void)sendRefreshMessage
{
    RCTextMessage * message =[RCTextMessage messageWithContent:@"ChatOrderRefresh"];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    messageModel.opt=@"ChatOrderRefresh";
    message.extra=[messageModel mj_JSONString];

    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
        
    }];
}

- (void)requestUserInfo{
    WS(weakSelf);
    [EMONetWork emo_get:api_user_info param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            EMOUserInfoModel *infoModel = [EMOUserInfoModel mj_objectWithKeyValues:response.data];
            
            if (infoModel) {
                USER.info.avatar   = infoModel.avatar;
                USER.info.nickname = infoModel.nickname;
                USER.info.sex      = infoModel.sex;
                USER.info.skill_info      = infoModel.skill_info.mutableCopy;
                USER.info.nofity_yujian=infoModel.nofity_yujian;
                USER.info.show_center=infoModel.show_center;
                USER.info.transfer_status=infoModel.transfer_status;
            }
            [EMOAccountModel saveUerInfo:[USER.info mj_keyValues]];
            
        }
    }];
}


@end
