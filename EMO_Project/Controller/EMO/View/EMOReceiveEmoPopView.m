//
//  EMOReceiveEmoPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOReceiveEmoPopView.h"

#import "EMOReplyUserCell.h"

#import "EMOEmoAlertPopView.h"

@interface EMOReceiveEmoPopView ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,UITextFieldDelegate>

@property (nonatomic, strong) UIView   * mainView;

@property (nonatomic, strong) UIImageView   * inputBgImgView;

@property (nonatomic, strong) UIButton  * downBtn;

@property (nonatomic, strong) UIImageView   * userImgView;

@property (nonatomic, strong) UILabel   * contentLab;

@property (nonatomic, strong) UIView   * lineView;

@property (nonatomic, strong) UILabel   * tipLab;

@property (nonatomic, strong) UIView *textBgView;

@property (nonatomic, strong) UITextField *textView;

@property (nonatomic, strong) UIButton   * sendBtn;

@property(nonatomic ,strong)UITableView * tableView;

@property (nonatomic, strong) NSMutableArray  *dataArray;

@property (nonatomic, strong) NSString   * inputStr;

///是否是回复完后的等待页面
@property (nonatomic, assign) BOOL   isWait;

@end

@implementation EMOReceiveEmoPopView

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.mainView.backgroundColor = KClearColor;

        [self addSubview:self.mainView];
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(8);
            make.right.mas_equalTo(self).offset(-8);
            make.top.bottom.mas_equalTo(0);
        }];
        [self.mainView addSubview:self.inputBgImgView];

        [self.inputBgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(0);
            make.height.mas_equalTo((KSCREEN_W-16)*.677);
        }];
        
        [self.inputBgImgView addSubview:self.downBtn];

        [self.downBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-10);
            make.top.mas_equalTo(self.inputBgImgView.mas_top).offset(10);
            make.size.mas_equalTo(CGSizeMake(70, 30));
        }];
        [self.inputBgImgView addSubview:self.userImgView];
        [self.userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.inputBgImgView.mas_centerX);
            make.top.mas_equalTo(self.inputBgImgView.mas_top).offset(-15);
            make.size.mas_equalTo(CGSizeMake(80, 80));
        }];
        self.userImgView.cornerRadius=40;

        [self.inputBgImgView addSubview:self.contentLab];
        
        [self.contentLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
            make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
            make.top.mas_equalTo(self.userImgView.mas_bottom).offset(20);
        }];

        [self.mainView addSubview:self.sendBtn];

        [self.sendBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
            make.height.mas_equalTo(48);
            make.width.mas_equalTo(80);
            make.bottom.equalTo(self.inputBgImgView.mas_bottom).offset(-20);
        }];
        self.sendBtn.cornerRadius=24;
        
        
        [self.mainView addSubview:self.textBgView];


        [self.textBgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
            make.height.mas_equalTo(48);
            make.right.mas_equalTo(self.sendBtn.mas_left).offset(-15);
            make.centerY.mas_equalTo(self.sendBtn.mas_centerY);
        }];
        self.textBgView.circle=YES;

        [self.textBgView addSubview:self.textView];

        [self.textView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(10);
            make.height.mas_equalTo(30);
            make.right.mas_equalTo(-10);
            make.centerY.mas_equalTo(self.textBgView.mas_centerY);
        }];

        [self.inputBgImgView addSubview:self.lineView];
        
        [self.lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
            make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
            make.top.mas_equalTo(self.contentLab.mas_bottom).offset(20);
            make.height.mas_equalTo(.5);
        }];

        [self.inputBgImgView addSubview:self.tipLab];
        
        [self.tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
            make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
            make.top.mas_equalTo(self.lineView.mas_bottom).offset(15);
            make.height.mas_equalTo(18);
        }];

        [self.inputBgImgView addSubview:self.tableView];
        [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
            make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
            make.top.equalTo(self.tipLab.mas_bottom).offset(10);
            make.bottom.equalTo(self.inputBgImgView.mas_bottom).offset(-20);
        }];

        if (@available(iOS 11.0, *)) {
            self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        }

        [self.lineView setHidden:YES];
        [self.tipLab setHidden:YES];
        [self.tableView setHidden:YES];
        [self EMOAddNotifiCationEvent];

        [NOTIFICATIONCENTER addObserver:self selector:@selector(textEditChanged:) name:UITextFieldTextDidChangeNotification object:nil];

        [self layoutIfNeeded];
                
    }
    return self;
}

- (void)setContentStr:(NSString *)contentStr
{
    [self.contentLab setText:contentStr];
}
- (void)setAvatarStr:(NSString *)avatarStr
{
    [self.userImgView emo_AFImage:avatarStr placehoderImage:DEFAULT_USERHEAD];
}
- (void)setNoteSendTime:(NSString *)noteSendTime
{
    _noteSendTime=noteSendTime;
    [self startTimeDown];
}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    RCMessage *msg = param[@"msg"];
    
    EMOChatMessageModel * extraModel =[EMOChatMessageModel mj_objectWithKeyValues:[msg.content.extra mj_JSONData]];

    if (event == EMOActionEventSuperChatEmoReceiverMessage)
    {
        
        if (self.isWait)
        {
            if ([extraModel.noteIdStr isEqualToString:self.noteIdStr])
            {
                [self.dataArray addObject:extraModel];
                dispatch_async(dispatch_get_main_queue(), ^{
                    [self.tableView reloadData];
                });
            }
        }
    }else if (event == EMOActionEventSuperChatEmoDeleteMessage)
    {
        if ([extraModel.noteIdStr isEqualToString:self.noteIdStr])
        {
            WS(weakSelf);
            [EMOIMSDKManager.shared cancleTime];

            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.textView resignFirstResponder];
                EMOEmoAlertPopView * statusView =[[EMOEmoAlertPopView alloc]initWithFrame:RootVC.view.bounds withStatesType:EMOEmoAlertPopViewType_Cancle];
                statusView.actionBlock = ^(NSInteger index) {
                    if (weakSelf.backBlock)
                    {
                        weakSelf.backBlock();
                    }
                };
                [self.superview addSubview:statusView];
                [statusView startAnimation];
            });


        }
    }else if (event == EMOActionEventSuperChatEmoEndMessage)
    {
        if ([extraModel.noteIdStr isEqualToString:self.noteIdStr])
        {
            WS(weakSelf);

            if (extraModel.toUserInfo&&extraModel.toUserInfo.user_id ==USER.info.user_id)
            {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [EMOIMSDKManager.shared cancleTime];
                    [EMOIMSDKManager.shared receiveEnd];

                    [weakSelf.textView resignFirstResponder];
                        if (weakSelf.endBlock)
                        {
                            weakSelf.endBlock(extraModel.fromUserInfo.user_id);
                        }
                });
            }else
            {
                dispatch_async(dispatch_get_main_queue(), ^{
                    [weakSelf.textView resignFirstResponder];
                    EMOEmoAlertPopView * statusView =[[EMOEmoAlertPopView alloc]initWithFrame:RootVC.view.bounds withStatesType:EMOEmoAlertPopViewType_Fail];
                    statusView.actionBlock = ^(NSInteger index) {
                        [EMOIMSDKManager.shared cancleTime];

                        if (weakSelf.backBlock)
                        {
                            weakSelf.backBlock();
                        }
                    };
                    [self.superview addSubview:statusView];
                    [statusView startAnimation];
                });
            }
        }
    }
    
}

-(void)sendNoteSucc:(dispatch_block_t)succ
{
    if (KStringIsNull(self.inputStr))
    {
        HUD(@"您还未填写回复内容");
        return;
    }
    [self.textView resignFirstResponder];
    
    [[EMOHUDManager shareInstance] show];

    EMOChatMessage * message =[EMOChatMessage messageWithContent:self.inputStr];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;
    messageModel.content=self.inputStr;
    messageModel.noteIdStr=self.noteIdStr;
    messageModel.noteSendTime=self.noteSendTime;
    messageModel.opt=@"EmoReceive";
    messageModel.fromUserInfo=userM;
    message.extra=[messageModel mj_JSONString];

    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{

        [[EMOHUDManager shareInstance] hide];
        
        succ();
    }];
}

-(void)changeWaitStatus
{
    [UIView animateWithDuration:.3 delay:0 options:UIViewAnimationOptionBeginFromCurrentState animations:^{
        [self.inputBgImgView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(KSCREEN_H-kNavHeight-kTabBarHeight-100);
            [self.lineView setHidden:NO];
            [self.tipLab setHidden:NO];
            [self.tableView setHidden:NO];

            [self.sendBtn setHidden:YES];
            [self.textBgView setHidden:YES];
            [self.textView setHidden:YES];

        }];

    } completion:^(BOOL finished) {
        [self layoutIfNeeded];

    }];
    
    [self firstInsertMessage];

}
///回复后插入首条消息
-(void)firstInsertMessage
{
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;
    messageModel.content=self.inputStr;
    messageModel.noteIdStr=self.noteIdStr;
    messageModel.noteSendTime=self.noteSendTime;
    messageModel.opt=@"EmoReceive";
    messageModel.fromUserInfo=userM;
    [self.dataArray addObject:messageModel];
    [self.tableView reloadData];
}

-(void)startTimeDown
{
    NSInteger nowDate =[NSDate getNowTimeStamp].integerValue;
    NSInteger downNum =120-(nowDate-self.noteSendTime.integerValue);
    if (downNum<=0)
    {
        WS(weakSelf);
        [self.downBtn setHidden:YES];
        EMOEmoAlertPopView * statusView =[[EMOEmoAlertPopView alloc]initWithFrame:RootVC.view.bounds withStatesType:EMOEmoAlertPopViewType_Cancle];
        statusView.actionBlock = ^(NSInteger index) {
            [EMOIMSDKManager.shared cancleTime];

            if (weakSelf.backBlock)
            {
                weakSelf.backBlock();
            }
        };
        [self.superview addSubview:statusView];
        [statusView startAnimation];
    }else
    {
        WS(weakSelf);
        [EMOIMSDKManager.shared countDownWithAllSecond:downNum perSecond:^(NSInteger second) {
            [weakSelf.downBtn setTitle:FORMAT(@"%zds",second) forState:0];
        } end:^{
            EMOEmoAlertPopView * statusView =[[EMOEmoAlertPopView alloc]initWithFrame:RootVC.view.bounds withStatesType:EMOEmoAlertPopViewType_Cancle];
            statusView.actionBlock = ^(NSInteger index) {
                if (weakSelf.backBlock)
                {
                    weakSelf.backBlock();
                }
            };
            [self.superview addSubview:statusView];
            [statusView startAnimation];
        }];
    }
}

#pragma mark  TableVeiwDatasource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.dataArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return  [tableView cellHeightForIndexPath:indexPath model:self.dataArray[indexPath.row] keyPath:@"dataModel" cellClass:[EMOReplyUserCell class] contentViewWidth:KSCREEN_W-76];
}
-(UIView *)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section
{
    UIView *footView =[UIView new];
    
    return footView;
}
-(CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section
{
    return 0;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOReplyUserCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOReplyUserCellID forIndexPath:indexPath];
    cell.showChat=NO;
    cell.dataModel=self.dataArray[indexPath.row];

    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}

#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return FCOLOR(@"#FFFFFF");
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView
{
    return IMAGE(@"EMO_empty_img");
}
- (NSAttributedString *)descriptionForEmptyDataSet:(UIScrollView *)scrollView {
    NSString *text = @"空空如也";
    
    NSMutableParagraphStyle *paragraph = [NSMutableParagraphStyle new];
    paragraph.lineBreakMode = NSLineBreakByWordWrapping;
    paragraph.alignment = NSTextAlignmentCenter;
    
    NSDictionary *attributes = @{
        NSFontAttributeName:[UIFont systemFontOfSize:14.0f],
        NSForegroundColorAttributeName:[UIColor lightGrayColor],
        NSParagraphStyleAttributeName:paragraph
    };
    
    return [[NSAttributedString alloc] initWithString:text attributes:attributes];
}

- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField{
//写你要实现的：页面跳转的相关代码
        
    return YES;
}
-(void)textEditChanged:(NSNotification *)notification{
    
    UITextField *textField = (UITextField *)notification.object;
    NSString *toBeString = textField.text;
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage]; // 键盘输入模式
    if ([lang isEqualToString:@"zh-Hans"]) { //简体中文输入，包括简体拼音，健体五笔，简体手写
        UITextRange *selectedRange = [textField markedTextRange];
        //获取高亮部分
        UITextPosition *position = [textField positionFromPosition:selectedRange.start offset:0];
        //没有高亮选择的字，则对已输入的文字进行字数统计和限制
        if (!position) {
            if(toBeString.length > 40) {
                textField.text = [toBeString substringToIndex:40];
                HUD(@"不能超过20个字符");
            }

        }
        //有高亮选择的字符串，则暂不对文字进行统计和限制
        else{
            return;
        }
    }
    //中文输入法以外的直接对其统计限制即可，不考虑其他语种情况：emoji表情、en-US
    else{
        if (toBeString.length > 40) {
            textField.text= [toBeString substringToIndex:40];
            HUD(@"不能超过40个字符");
        }
    }
    
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];
    self.inputStr=textField.text;

}

#pragma mark - lazy

- (NSMutableArray *)dataArray
{
    if (!_dataArray)
    {
        _dataArray=[NSMutableArray array];
    }
    return _dataArray;
}
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate=self;
        _tableView.dataSource=self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(10, 0, KSCREEN_W, 0.1)];
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOReplyUserCell class] forCellReuseIdentifier:EMOReplyUserCellID];
    }
    return _tableView;
}

- (UIImageView *)inputBgImgView
{
    if (!_inputBgImgView)
    {
        _inputBgImgView =[UIImageView new];
        UIImage * img =IMAGE(@"纸张");
        CGFloat top = img.size.height/2.0;
        CGFloat left = img.size.width/2.0;
        CGFloat bottom = img.size.height/2.0;
        CGFloat right = img.size.width/2.0;

        UIEdgeInsets insets = UIEdgeInsetsMake(top, bottom, left, right);
        img = [img resizableImageWithCapInsets:insets resizingMode:UIImageResizingModeStretch];

        _inputBgImgView.image=img;

//        _inputBgImgView.contentMode=UIViewContentModeScaleAspectFill;
        _inputBgImgView.userInteractionEnabled=YES;
    }
    return _inputBgImgView;
}
- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCMedium(17) textColor:@"#825307" textAlignment:NSTextAlignmentLeft];
        _contentLab.numberOfLines=0;

    }
    return _contentLab;
}

- (UIButton *)downBtn
{
    if (!_downBtn)
    {
        _downBtn=[UIButton buttonWithTitle:@"120s" titleColor:@"#9E7D49" font:PFSCRegular(17)];
        [_downBtn setImage:IMAGE(@"倒计时icon") forState:UIControlStateNormal];
        
        [_downBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:2];
    }
    return _downBtn;
}
- (UIView *)textBgView
{
    if (!_textBgView)
    {
        _textBgView =[UIView new];
        _textBgView.backgroundColor=WhiteColor;
    }
    return _textBgView;
}
- (UITextField *)textView
{
    if (!_textView)
    {
        _textView=[[UITextField alloc]init];
        _textView.delegate = self;
        NSMutableAttributedString *attrString = [[NSMutableAttributedString alloc] initWithString:@"安慰一下TA吧" attributes:
             @{NSForegroundColorAttributeName:FCOLOR(@"#D2C0A5"),
               NSFontAttributeName:PFSCRegular(14)}
             ];
        _textView.attributedPlaceholder = attrString;
        _textView.clearButtonMode = UITextFieldViewModeWhileEditing;
        _textView.textAlignment = NSTextAlignmentLeft;
        _textView.textColor=FCOLOR(@"#D2C0A5");
        _textView.font=PFSCRegular(17);
        _textView.delegate=self;
    }
    return _textView;
}

- (UIButton *)sendBtn
{
    if (!_sendBtn)
    {
        _sendBtn=[UIButton buttonWithTitle:@"发送" titleColor:@"#F4F7FC" font:PFSCRegular(16)];
        [_sendBtn setBackgroundColor:FCOLOR(@"#786BF7")];
        
        WS(weakSelf);
        [_sendBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf.textView resignFirstResponder];
            [weakSelf sendNoteSucc:^{
                dispatch_async(dispatch_get_main_queue(), ^{
                    weakSelf.isWait=YES;
                    [weakSelf changeWaitStatus];
                });
            }];
        }];
    }
    return _sendBtn;
}
- (UIView *)mainView
{
    if (!_mainView)
    {
        _mainView =[UIView new];
    }
    return _mainView;

}

- (UILabel *)tipLab
{
    if (!_tipLab)
    {
        _tipLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#C1A984" textAlignment:NSTextAlignmentLeft];
        _tipLab.text=@"TA正在选择一个最喜欢的回复喔~";
        _tipLab.numberOfLines=0;

    }
    return _tipLab;
}
- (UIView *)lineView
{
    if (!_lineView)
    {
        _lineView=[UIView new];
        _lineView.backgroundColor=FCOLOR(@"#B4986A");
    }
    return _lineView;
}
-(void)dealloc
{
    [NOTIFICATIONCENTER removeObserver:self];
}

@end
