//
//  EMOEmoMessageWaitView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOEmoMessageWaitView.h"

#import "EMOReplyUserCell.h"

#import "EMOEmoAlertPopView.h"

@interface EMOEmoMessageWaitView ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (nonatomic,strong) UIView * mainView;

@property (nonatomic, strong) UIImageView   * inputBgImgView;

@property (nonatomic, strong) UIButton  * downBtn;

@property (nonatomic, strong) UIImageView   * userImgView;

@property (nonatomic, strong) UILabel   * contentLab;

@property (nonatomic, strong) UILabel   * tipLab;

@property(nonatomic ,strong)UITableView * tableView;

@property (nonatomic, strong) NSMutableArray  *dataArray;

@property (nonatomic, strong) NSTimer *timer;

@property (nonatomic, strong) UIImageView   * tipImgView;

@end

@implementation EMOEmoMessageWaitView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    {
        self.mainView = [[UIView alloc] init];
        [self addSubview:self.mainView];

        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = KClearColor;

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(8);
            make.right.mas_equalTo(self).offset(-8);
            make.height.mas_equalTo(KSCREEN_H-kNavHeight-kTabBarHeight-100);
            make.bottom.equalTo(self.mas_bottom).offset(-(KSCREEN_H-((KSCREEN_H-kNavHeight-kTabBarHeight-100)))/2);
        }];
        [self setupSubViews];

    }
    return self;
}
- (void)setSecond:(NSInteger)second
{
    [self.downBtn setTitle:FORMAT(@"%zds",second) forState:0];
}
- (void)setInputStr:(NSString *)inputStr
{
    _inputStr=inputStr;
    
    [self.contentLab setText:inputStr];
}

- (void)setListArray:(NSMutableArray *)listArray
{
    self.dataArray=[NSMutableArray arrayWithArray:listArray];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tableView reloadData];
    });
}
- (void)showTenSecondTipImg
{
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tipImgView setHidden:NO];
    });
}
-(void)setupSubViews
{

    [self.mainView addSubview:self.inputBgImgView];

    [self.inputBgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.mas_equalTo(UIEdgeInsetsZero);
    }];
    [self.inputBgImgView addSubview:self.userImgView];
    [self.userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(self.inputBgImgView.mas_centerX);
        make.top.mas_equalTo(self.inputBgImgView.mas_top).offset(-35);
        make.size.mas_equalTo(CGSizeMake(84, 84));
    }];
    self.userImgView.cornerRadius=42;
    
    
    [self.inputBgImgView addSubview:self.downBtn];

    [self.downBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-15);
        make.top.mas_equalTo(self.inputBgImgView.mas_top).offset(10);
        make.size.mas_equalTo(CGSizeMake(70, 30));
    }];
    
    [self.inputBgImgView addSubview:self.tipImgView];
    [self.tipImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(self.downBtn.mas_top);
        make.right.mas_equalTo(-28);
        make.size.mas_equalTo(CGSizeMake(198, 38));
    }];
    [self.tipImgView setHidden:YES];

    [self.inputBgImgView addSubview:self.contentLab];
    
    [self.contentLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
        make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
        make.top.mas_equalTo(self.userImgView.mas_bottom).offset(20);
    }];
    
    UIView *lineView =[UIView new];
    lineView.backgroundColor=FCOLOR(@"#B4986A");

    [self.inputBgImgView addSubview:lineView];
    
    [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
        make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
        make.top.mas_equalTo(self.contentLab.mas_bottom).offset(20);
        make.height.mas_equalTo(.5);
    }];

    [self.inputBgImgView addSubview:self.tipLab];
    
    [self.tipLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.inputBgImgView.mas_right).offset(-30);
        make.left.mas_equalTo(self.inputBgImgView.mas_left).offset(30);
        make.top.mas_equalTo(lineView.mas_bottom).offset(15);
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
    

}

//
///// action 事件
///// @param event action 类型
///// @param param action 参数
//- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
//
//    if (event == EMOActionEventSuperChatEmoReceiverMessage)
//    {
//        RCMessage *msg = param[@"msg"];
//
//        EMOChatMessageModel * extraModel =[EMOChatMessageModel mj_objectWithKeyValues:[msg.content.extra mj_JSONData]];
//
//        [self.dataArray addObject:extraModel];
//        dispatch_async(dispatch_get_main_queue(), ^{
//            [self.tableView reloadData];
//        });
//    }
//
//}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{

    for (UITouch * touch in touches) {

        if (touch.view != self) {
            return;
        }
    }
    
    EMOEmoAlertPopView * creatRoomView =[[EMOEmoAlertPopView alloc]initWithFrame:RootVC.view.bounds withStatesType:EMOEmoAlertPopViewType_Receive];
    WS(weakSelf);
    creatRoomView.actionBlock = ^(NSInteger index) {
        if (index==0)
        {
            [weakSelf delteNoteSucc:^{
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (weakSelf.backBlock)
                    {
                        weakSelf.backBlock();
                    }
                });
            }];
        }
    };
    [self.superview addSubview:creatRoomView];
    [creatRoomView startAnimation];

}
-(void)delteNoteSucc:(dispatch_block_t)succ
{
    EMOChatMessage * message =[EMOChatMessage messageWithContent:@""];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;
    messageModel.noteIdStr=self.noteIdStr;
    messageModel.noteSendTime=self.noteSendTime;
    messageModel.opt=@"EmoDelete";
    messageModel.fromUserInfo=userM;
    message.extra=[messageModel mj_JSONString];
    
    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
        succ();
    }];
}
- (void)closeView
{
    [EMOIMSDKManager.shared cancleTime];

    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset(( - KSCREEN_W-kNavHeight-kTabBarHeight-100));
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) {
        self.hidden = YES;
    }];
}

- (void)startAnimation
{
    self.hidden = NO;
    
    [UIView animateWithDuration:.3 delay:0 options:UIViewAnimationOptionBeginFromCurrentState animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset(-(KSCREEN_H-((KSCREEN_H-kNavHeight-kTabBarHeight-100)))/2);
        }];

    } completion:^(BOOL finished) {
        [self layoutIfNeeded];
    }];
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
    cell.sd_indexPath=indexPath;
    cell.showChat=YES;
    cell.dataModel=self.dataArray[indexPath.row];

    WS(weakSelf);
    cell.chatActionBlock = ^(NSIndexPath *index) {
        EMOChatMessageModel * model =weakSelf.dataArray[index.row];

        [EMOCommenMethods showAlertTitle:@"提示" message:@"是否要发起1V1聊天？" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{ } sureBlock:^{
            
            [weakSelf sendEndNoteWithUser:model.fromUserInfo Succ:^{
                dispatch_async(dispatch_get_main_queue(), ^{
                    if (weakSelf.chooseBlock)
                    {
                        weakSelf.chooseBlock(model.fromUserInfo);
                    }
                });
            }];

        }];
    };
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}

-(void)sendEndNoteWithUser:(EMOUserInfo *)userInfo Succ:(dispatch_block_t)succ
{
    EMOChatMessage * message =[EMOChatMessage messageWithContent:@""];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;
    messageModel.content=@"EmoEnd";
    messageModel.noteIdStr=self.noteIdStr;
    messageModel.noteSendTime=self.noteSendTime;
    messageModel.opt=@"EmoEnd";
    messageModel.fromUserInfo=userM;
    messageModel.toUserInfo=userInfo;
    message.extra=[messageModel mj_JSONString];

    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
        succ();
    }];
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
    NSString *text = @"暂时无人回复，再等等哦";
    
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
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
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

- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[[UIImageView alloc] initWithImage:IMAGE(@"emo对话框")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFill;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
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
- (UILabel *)tipLab
{
    if (!_tipLab)
    {
        _tipLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#C1A984" textAlignment:NSTextAlignmentLeft];
        _tipLab.text=@"只能选择一个你最喜欢的回复喔";
        _tipLab.numberOfLines=0;

    }
    return _tipLab;
}

- (UIButton *)downBtn
{
    if (!_downBtn)
    {
        _downBtn=[UIButton buttonWithTitle:@"0s" titleColor:@"#9E7D49" font:PFSCRegular(17)];
        [_downBtn setImage:IMAGE(@"倒计时icon") forState:UIControlStateNormal];
        [_downBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:2];
    }
    return _downBtn;
}

-(void)dealloc
{
    [NOTIFICATIONCENTER removeObserver:self];
    [EMOIMSDKManager.shared cancleTime];
}
@end
