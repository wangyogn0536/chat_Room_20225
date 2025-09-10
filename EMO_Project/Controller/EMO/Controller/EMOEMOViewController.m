//
//  EMOEMOViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMOEMOViewController.h"

#import "LNDanmakuMaster.h"

#import "EMOEmoInputView.h"

#import "EMOEmoStatesView.h"

#import "EMODanMuView.h"

#import "EMOReceiveEmoPopView.h"

#import "EMOEmoAlertPopView.h"

#import "EMOEmoMessageWaitView.h"


#import "EMOEmoDanMuModel.h"

#import "EMOEmoLookViewController.h"

@interface EMOEMOViewController ()<LNDanmakuPlayerDelegate>

/* 弹幕视图 */
@property (nonatomic, strong) LNDanmakuPlayer* danmakuPlayer;

@property (nonatomic, strong) NSTimer *timer;

@property (nonatomic, strong) UIImageView   * bgImageView;

@property (nonatomic, strong) UIImageView   * stateImgView;

@property (nonatomic, strong) UILabel   * emoLab;

@property (nonatomic, strong) EMOEmoInputView   * emoInputView;

@property (nonatomic, strong) UILabel   * yuLab;

@property (nonatomic, strong) NSArray   * dmArray;

@property (nonatomic, assign) BOOL lingGan;

@property (nonatomic, strong) NSString   * contentStr;

@property (nonatomic, assign) NSInteger dmNum;

@end

@implementation EMOEMOViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self.navigationController.navigationBar setHidden:YES];
    if (self.lingGan) {
        if (!CheckArrayNull(self.dmArray))
        {
            [self startDanmuAnimation];
        }else
        {
            [self getInspiration];
        }
    }
    [self getPublicNumber];
}
- (void)viewDidDisappear:(BOOL)animated
{
    [super viewDidDisappear:animated];
    if (_timer) {
        [_timer invalidate];
        _timer = nil;
    }
}
-(void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    [self.navigationController.navigationBar setHidden:NO];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.lingGan=YES;
    // Do any additional setup after loading the p.
    [self setupSubView];
    [self setupPlayer];

    [self addSubviews];
    [self addConstraints];
    [self.danmakuPlayer.containerView setHidden:NO];
    
}

#pragma mark NetWorking

///获取灵感弹幕
- (void)getInspiration{
    WS(weakSelf);
    [EMONetWork emo_get:api_notes_get_inspiration param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            NSMutableArray *datas = [EMOEmoDanMuModel mj_objectArrayWithKeyValuesArray:response.data];
            
            weakSelf.dmArray=[NSMutableArray arrayWithArray:datas];
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf startDanmuAnimation];
            });
        }
    }];
}
///获取发布次数
- (void)getPublicNumber{
    WS(weakSelf);
    [EMONetWork emo_get:api_notes_getNumber param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSString * leftNum =FORMAT(@"%@",response.data[@"left_numbers"]);
            NSString * totalNum =FORMAT(@"%@",response.data[@"total_numbers"]);
            weakSelf.yuLab.text=FORMAT(@"今日emo剩余次数%@/%@",KIFISNULLRTZERO(leftNum),KIFISNULLRTZERO(totalNum));
        }
    }];
}
- (void)clearPublicNumber{
    [EMONetWork emo_get:api_notes_clear_number param:@{} succ:^(EMOResponse * _Nonnull response) {
    }];
}

-(void)publicEmo
{
    if (KStringIsNull(self.contentStr))
    {
        HUD(@"请写下您的EMO瞬间");
        return;
    }
    [self.emoInputView textResignFirstResponder];
    [EMOHUDManager.shareInstance show];
    WS(weakSelf);
    [EMONetWork emo_post:api_notes_create_notes param:@{@"content":KIFISNULL(self.contentStr)} succ:^(EMOResponse * _Nonnull response) {
        [EMOHUDManager.shareInstance hide];

        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSString * leftNum =response.data[@"start_time"];
            NSString * noteId =response.data[@"id"];

            
            [weakSelf sendNoteWithNoteId:noteId SendTime:leftNum Succ:^{
                dispatch_async(dispatch_get_main_queue(), ^{
                    [weakSelf getPublicNumber];
                    [weakSelf showWaitViewWithNoteId:noteId SendTime:leftNum];
                });
            }];
        }
    }];
}
-(void)showWaitViewWithNoteId:(NSString *)noteIdStr SendTime:(NSString *)sendTime
{
    EMOEmoLookViewController * waitVC =[EMOEmoLookViewController new];
    waitVC.noteIdStr=noteIdStr;
    waitVC.noteSendTime=sendTime;
    waitVC.inputStr=self.contentStr;
    waitVC.modalPresentationStyle = UIModalPresentationFullScreen;

    [self presentViewController:waitVC animated:YES completion:nil];

}

-(void)sendNoteWithNoteId:(NSString *)noteIdStr SendTime:(NSString *)sendTime Succ:(dispatch_block_t)succ
{
    EMOChatMessage * message =[EMOChatMessage messageWithContent:self.contentStr];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    EMOUserInfo * userM =[EMOUserInfo new];
    userM.nickname=USER.info.nickname;
    userM.avatar=USER.info.avatar;
    userM.user_id=USER.info.user_id;
    userM.sex=USER.info.sex;
    messageModel.content=self.contentStr;
    messageModel.noteIdStr=noteIdStr;
    messageModel.noteSendTime=sendTime;
    messageModel.opt=@"EmoPublic";
    messageModel.fromUserInfo=userM;
    message.extra=[messageModel mj_JSONString];
//    ConversationType_ULTRAGROUP

    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
        succ();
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
    CGFloat textH=(KSCREEN_W-16)*.677+kSafeTopSpace+107;
    self.danmakuPlayer.containerView.frame = FRAME(0, textH, KSCREEN_W, KSCREEN_H-textH);
}
-(void)invalidateTime
{
    if (_timer)
    {
        [_timer invalidate];
        _timer = nil;
    }
}
-(void)startDanmu
{
    if (_timer)
    {
        [_timer invalidate];
        _timer = nil;
    }
    
    _timer = [NSTimer timerWithTimeInterval:1 target:self selector:@selector(startDanmuAnimation) userInfo:nil repeats:YES];
    
    [[NSRunLoop currentRunLoop] addTimer:_timer forMode:NSRunLoopCommonModes];
}
-(void)startDanmuAnimation
{
    for (int a=0; a<self.dmArray.count; a++)
    {
        [self addDanmaku:self.dmArray[a]];
    }
    NSLog(@"addDamMu");

    self.dmNum=0;
}
//显示弹幕
- (void)addDanmaku:(EMOEmoDanMuModel *)model
{
    CGFloat strW =[NSString getTextWidth:model.content font:PFSCMedium(14)];
    EMODanMuView *dmView = [[EMODanMuView alloc] initWithFrame:FRAME(0, 0, strW+30, 40)];
    dmView.dmTextStr=model.content;
    dmView.tag=model.dmIdStr.integerValue;
    UITapGestureRecognizer *tapGesture = [[UITapGestureRecognizer alloc] initWithTarget:self action:@selector(customTapGesture:)];
    [dmView addGestureRecognizer:tapGesture];

    LNDanmakuAttributes *attributes = [[LNDanmakuAttributes alloc] init];
    attributes.presentView = dmView;
    attributes.size = CGSizeMake(strW+30, 40);
    
    
    float totalTime = 15.f;
    attributes.danmakuTime = (attributes.size.width/(attributes.size.width + self.view.bounds.size.width)) * totalTime;

    attributes.trackTime = 5.f + ((rand()%100)/100.f)*3.f;

    [self.danmakuPlayer insertAttributes:@[attributes]];
}
- (void)customTapGesture:(UIGestureRecognizer *)tapGesture
{
    EMODanMuView * view =(EMODanMuView *)tapGesture.view;

    self.emoInputView.inputStr=view.dmTextStr;
    self.contentStr=view.dmTextStr;
}
- (void)danmakuPlayerDidDisplayAttributes:(LNDanmakuAbstractAttributes *)attributes
{
    self.dmNum+=1;
    if (self.dmNum==self.dmArray.count)
    {
        [self startDanmuAnimation];
    }
}

#pragma mark UI
-(void)setupSubView
{
    [self.view addSubview:self.bgImageView];
    self.bgImageView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    
    [self.view addSubview:self.stateImgView];
    self.stateImgView.sd_layout
    .rightSpaceToView(self.view, 15)
    .topSpaceToView(self.view, kSafeTopSpace+20)
    .widthIs(47)
    .heightIs(27);
    
    
    [self.view addSubview:self.emoLab];
    self.emoLab.sd_layout
    .leftSpaceToView(self.view, 15)
    .rightSpaceToView(self.stateImgView, 15)
    .centerYEqualToView(self.stateImgView)
    .heightIs(21);

    
    [self.view addSubview:self.emoInputView];
    
    self.emoInputView.sd_layout
    .leftSpaceToView(self.view, 8)
    .rightSpaceToView(self.view, 8)
    .topSpaceToView(self.stateImgView,15)
    .heightIs((KSCREEN_W-16)*.677);
    
    [self.view addSubview:self.yuLab];
    self.yuLab.sd_layout
    .topSpaceToView(self.emoInputView,15)
    .centerXEqualToView(self.view)
    .heightIs(30)
    .widthIs(185);
    self.yuLab.circle=YES;
    
}

#pragma mark lazy

- (UIImageView *)bgImageView
{
    if (!_bgImageView)
    {
        _bgImageView=[UIImageView new];
        _bgImageView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImageView.image=IMAGE(@"有月亮-BK");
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

- (UIImageView *)stateImgView
{
    if (!_stateImgView)
    {
        _stateImgView =[UIImageView new];
        _stateImgView.image=USER.info.emoReceverStatus?IMAGE(@"开关设置"):IMAGE(@"开关设置1");

        _stateImgView.contentMode=UIViewContentModeScaleAspectFill;
        _stateImgView.clipsToBounds=YES;
        _stateImgView.userInteractionEnabled=YES;
        WS(weakSelf);
        [_stateImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
//            [weakSelf clearPublicNumber];
            EMOEmoStatesView *statusView = [[EMOEmoStatesView alloc]initWithFrame:RootVC.view.bounds];
            statusView.selectBlock = ^(NSInteger selectIndex) {
                weakSelf.stateImgView.image=USER.info.emoReceverStatus?IMAGE(@"开关设置"):IMAGE(@"开关设置1");
            };
            [RootVC.view addSubview:statusView];
            [statusView startAnimation];
        }];
    }
    return _stateImgView;
}

- (UILabel *)emoLab
{
    if (!_emoLab)
    {
        _emoLab=[UILabel labelWithFont:PFSCMedium(18) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
        _emoLab.text=@"Emo";
    }
    return _emoLab;
}
- (UILabel *)yuLab
{
    if (!_yuLab)
    {
        _yuLab=[UILabel labelWithFont:PFSCRegular(16) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _yuLab.text=@"今日emo剩余次数0/5";
        _yuLab.backgroundColor=UIColorFromHexAlpha(0x444A70, .67);
    }
    return _yuLab;
}
- (EMOEmoInputView *)emoInputView
{
    if (!_emoInputView)
    {
        _emoInputView=[EMOEmoInputView new];
        WS(weakSelf);
        _emoInputView.publicBlock = ^{
            [weakSelf publicEmo];
        };
        _emoInputView.contentBlock = ^(NSString * _Nonnull contentStr) {
            weakSelf.contentStr=contentStr;
            
        };
        _emoInputView.lgStatesChangeBlock = ^(BOOL selected) {
            if (!selected)
            {
                if (!CheckArrayNull(weakSelf.dmArray))
                {
                    [weakSelf startDanmuAnimation];
                }else
                {
                    [weakSelf getInspiration];
                }
                [weakSelf.bgImageView setImage:IMAGE(@"有月亮-BK")];
                [weakSelf.danmakuPlayer.containerView setHidden:NO];
            }else
            {
                [weakSelf.bgImageView setImage:IMAGE(@"无月亮-BK")];
                [weakSelf invalidateTime];
                [weakSelf.danmakuPlayer.containerView setHidden:YES];
                [weakSelf.danmakuPlayer clear];
            }
            weakSelf.lingGan=selected;
        };

    }
    return _emoInputView;
}


@end
