//
//  EMOEmoLookViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/20.
//

#import "EMOEmoLookViewController.h"

#import "LNDanmakuMaster.h"

#import "EMOUserDanMuView.h"

#import "EMOReceiveEmoPopView.h"

#import "EMOEmoAlertPopView.h"

#import "EMOEmoMessageWaitView.h"


#import "EMOEmoDanMuModel.h"

@interface EMOEmoLookViewController ()<LNDanmakuPlayerDelegate>

/* 弹幕视图 */
@property (nonatomic, strong) LNDanmakuPlayer* danmakuPlayer;

@property (nonatomic, strong) UIImageView   * bgImageView;

@property (nonatomic, strong) UIButton   * closeBtn;

@property (nonatomic, strong) UILabel   * emoLab;

@property (nonatomic, strong) UILabel   * timeLab;

@property (nonatomic, strong) NSArray   * dmArray;
@property (nonatomic, strong) EMOEmoMessageWaitView   * receiveView;

@property (nonatomic, strong) NSMutableArray  *dataArray;

@property (nonatomic, assign) BOOL   isShowTip;
@property (nonatomic, assign) BOOL   isHaveReceive;

@end

@implementation EMOEmoLookViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
}
- (void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
    [EMOIMSDKManager.shared cancleTime];
}
-(void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the p.
    [self setupSubView];
    [self setupPlayer];

    [self addSubviews];
    [self addConstraints];
    [self.danmakuPlayer.containerView setHidden:NO];
    [self startTimeDown];

    [self EMOAddNotifiCationEvent];

}
/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    WS(weakSelf);
    if (event == EMOActionEventSuperChatEmoReceiverMessage)
    {
        RCMessage *msg = param[@"msg"];
        self.isHaveReceive=YES;
        EMOChatMessageModel * extraModel =[EMOChatMessageModel mj_objectWithKeyValues:[msg.content.extra mj_JSONData]];
        
        [self.dataArray addObject:extraModel];
        self.receiveView.listArray=self.dataArray;
        dispatch_async(dispatch_get_main_queue(), ^{
            if (weakSelf.receiveView.hidden)
            {
                [weakSelf.receiveView setHidden:NO];
            }
        });
    }else if (event == EMOActionEventSuperChatEmoCheckMessage)
    {
        RCMessage *msg = param[@"msg"];
        
        EMOChatMessageModel * extraModel =[EMOChatMessageModel mj_objectWithKeyValues:[msg.content.extra mj_JSONData]];
        dispatch_async(dispatch_get_main_queue(), ^{
            [self addDanmaku:extraModel.fromUserInfo];
        });

    }
    
}
-(void)startTimeDown
{
    WS(weakSelf);
    [EMOIMSDKManager.shared countDownWithAllSecond:120 perSecond:^(NSInteger second) {
        weakSelf.receiveView.second=second;
        weakSelf.timeLab.text=FORMAT(@"%zds",second);
        if (second==10) {
            [weakSelf.receiveView showTenSecondTipImg];
        }
    } end:^{
        if (weakSelf.isHaveReceive)
        {
            [EMOCommenMethods showAlertTitle:@"提示" message:@"由于未在倒计时结束前选择回复\n纸条已经被销毁噜~" cancelButtonTitle:@"" sureButtonTitle:@"好的吧" cancelBlock:^{ } sureBlock:^{
                [weakSelf dismissViewControllerAnimated:YES completion:^{
                }];

            }];

        }else
        {
            EMOEmoAlertPopView * statusView =[[EMOEmoAlertPopView alloc]initWithFrame:RootVC.view.bounds withStatesType:EMOEmoAlertPopViewType_TimeOut];
            statusView.actionBlock = ^(NSInteger index) {
                [weakSelf dismissViewControllerAnimated:YES completion:^{
                }];
            };
            [self.view addSubview:statusView];
            [statusView startAnimation];
        }

    }];
}

#pragma mark DanMu

- (void)setupPlayer
{
    //horizontal
    for (int i = 0; i < 4; i++) {
        LNDanmakuHorizontalMoveTrackController *horizontalTrackController = [[LNDanmakuHorizontalMoveTrackController alloc] init];
        horizontalTrackController.horizontalTrack.startPosition = CGPointMake(0,20+ (27 + 40) * i);
        horizontalTrackController.horizontalTrack.width = self.view.frame.size.width;
        horizontalTrackController.spaceTimeInterval = 0.f;
        [self.danmakuPlayer addTrack:horizontalTrackController];
    }
    
    [self.danmakuPlayer start];
}

- (void)addSubviews
{
    [self.bgImageView addSubview:self.danmakuPlayer.containerView];
}

- (void)addConstraints
{
    CGFloat textH=(KSCREEN_W-16)*.677;
    self.danmakuPlayer.containerView.frame = FRAME(0, 100, KSCREEN_W,150);
}
//显示弹幕
- (void)addDanmaku:(EMOUserInfo *)model
{
    NSString * content =FORMAT(@"%@查看了你的纸条",model.nickname);
    CGFloat strW =[NSString getTextWidth:content font:PFSCRegular(12)];
    EMOUserDanMuView *dmView = [[EMOUserDanMuView alloc] initWithFrame:FRAME(0, 0, strW+40, 28)];
    dmView.userModel=model;
    dmView.cornerRadius=14;
//    dmView.tag=model.dmIdStr.integerValue;
//    UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(customTapGesture:)];
//    [dmView addGestureRecognizer:tapGesture];

    LNDanmakuAttributes *attributes = [[LNDanmakuAttributes alloc] init];
    attributes.presentView = dmView;
    attributes.size = CGSizeMake(strW+40, 28);
    
    float totalTime = 15.f;
    attributes.danmakuTime = (attributes.size.width/(attributes.size.width + self.view.bounds.size.width)) * totalTime;

    attributes.trackTime = 5.f + ((rand()%100)/100.f)*3.f;

    [self.danmakuPlayer insertAttributes:@[attributes]];
}
//- (void)customTapGesture:(UIGestureRecognizer *)tapGesture
//{
//    EMODanMuView * view =(EMODanMuView *)tapGesture.view;
//
//    self.emoInputView.inputStr=view.dmTextStr;
//    self.contentStr=view.dmTextStr;
//}
#pragma mark UI
-(void)setupSubView
{
    [self.view addSubview:self.bgImageView];
    self.bgImageView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    
    [self.view addSubview:self.closeBtn];
    self.closeBtn.sd_layout
    .leftSpaceToView(self.view, 15)
    .topSpaceToView(self.view, kSafeTopSpace+20)
    .widthIs(30)
    .heightIs(30);
    
    
    [self.view addSubview:self.emoLab];
    self.emoLab.sd_layout
    .leftSpaceToView(self.view, 15)
    .rightSpaceToView(self.view, 15)
    .centerYEqualToView(self.view)
    .heightIs(21);

    [self.view addSubview:self.timeLab];
    self.timeLab.sd_layout
    .leftSpaceToView(self.view, 15)
    .rightSpaceToView(self.view, 15)
    .bottomSpaceToView(self.view, 150)
    .heightIs(30);


    [self.view addSubview:self.receiveView];
    [self.receiveView setHidden:YES];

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


- (void)deleteNote{
    WS(weakSelf);
    [EMONetWork emo_get:api_notes_del_notes param:@{@"note_id":self.noteIdStr} succ:^(EMOResponse * _Nonnull response) {
    }];
}

#pragma mark lazy

- (EMOEmoMessageWaitView *)receiveView
{
    if (!_receiveView)
    {
        _receiveView =[[EMOEmoMessageWaitView alloc] initWithFrame:self.view.bounds];
        _receiveView.noteSendTime=self.noteSendTime;
        _receiveView.noteIdStr=self.noteIdStr;
        _receiveView.inputStr=self.inputStr;
        
        WS(weakSelf);
        _receiveView.backBlock = ^{
            [EMOIMSDKManager.shared cancleTime];

            [weakSelf deleteNote];
            [weakSelf dismissViewControllerAnimated:YES completion:^{
            }];
        };

        _receiveView.chooseBlock = ^(EMOUserInfo * _Nonnull userModel) {
            [EMOIMSDKManager.shared cancleTime];
            [weakSelf deleteNote];
            [weakSelf dismissViewControllerAnimated:YES completion:^{
                EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
                singleChatVC.user_id = [EMOAPPTool chatUserID:userModel.user_id];
                [EMOCommenMethods.currentVC.navigationController pushViewController:singleChatVC animated:YES];
            }];
        };
    }
    return _receiveView;
}

- (UIImageView *)bgImageView
{
    if (!_bgImageView)
    {
        _bgImageView=[UIImageView new];
        _bgImageView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImageView.image=IMAGE(@"emoBK");
        _bgImageView.userInteractionEnabled=YES;
    }
    return _bgImageView;
}

- (LNDanmakuPlayer *)danmakuPlayer
{
    if (!_danmakuPlayer) {
        _danmakuPlayer = [[LNDanmakuPlayer alloc] init];
        _danmakuPlayer.delegate = self;

    }
    return _danmakuPlayer;
}

- (UILabel *)emoLab
{
    if (!_emoLab)
    {
        _emoLab=[UILabel labelWithFont:PFSCMedium(18) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _emoLab.text=@"小纸星在等待有缘人...";
    }
    return _emoLab;
}
- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab=[UILabel labelWithFont:PFSCBold(35) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _timeLab.text=@"0";
    }
    return _timeLab;
}
- (UIButton *)closeBtn
{
    if (!_closeBtn)
    {
        _closeBtn =[UIButton buttonWithImage:@"emo_close"];
        WS(weakSelf);
        [_closeBtn addTouchHandler:^(UIButton * _Nonnull button) {
            EMOEmoAlertPopView * creatRoomView =[[EMOEmoAlertPopView alloc]initWithFrame:RootVC.view.bounds withStatesType:EMOEmoAlertPopViewType_Back];
            creatRoomView.actionBlock = ^(NSInteger index) {
                if (index==0)
                {
                    [weakSelf delteNoteSucc:^{
                        dispatch_async(dispatch_get_main_queue(), ^{
                            [weakSelf deleteNote];

                            [weakSelf dismissViewControllerAnimated:YES completion:^{
                            }];
                        });
                    }];
                }
            };
            [weakSelf.view addSubview:creatRoomView];
            [creatRoomView startAnimation];

        }];
    }
    return _closeBtn;
}

- (NSMutableArray *)dataArray
{
    if (!_dataArray)
    {
        _dataArray=[NSMutableArray array];
    }
    return _dataArray;
}

@end
