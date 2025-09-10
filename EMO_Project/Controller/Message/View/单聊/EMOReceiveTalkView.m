//
//  EMOReceiveTalkView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/1.
//

#import "EMOReceiveTalkView.h"
#import "EMOChatTalkView.h"

@interface EMOReceiveTalkView ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel * userTitleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UIView * lineView;

@property(nonatomic,strong)UIButton * rightBtn;
@property(nonatomic,strong)UIButton * leftBtn;

@property (nonatomic, strong) RCCallSession * callSession;

@property (nonatomic, strong) AVAudioPlayer *audioPlayer;

@end

@implementation EMOReceiveTalkView
-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
//        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.bgView.backgroundColor = WhiteColor;
        [self setupSubViews];
        [self setupViewsLayout];
        [self EMOAddNotifiCationEvent];

    }
    return self;
}
/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{

    if (event == EMOActionEventMessageCancle)
    {
        [self endPalyAudio];
        [self closeView];
    }

}

-(void)setupSubViews
{
    [self addSubview:self.bgView];
    [self.bgView addSubview:self.userImgView];
    [self.bgView addSubview:self.userTitleLab];
    [self.bgView addSubview:self.contentLab];
    [self.bgView addSubview:self.lineView];

    [self.bgView addSubview:self.rightBtn];
    [self.bgView addSubview:self.leftBtn];

}
-(void)setupViewsLayout
{
    
    [self.bgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.mas_equalTo(UIEdgeInsetsZero);
//        make.centerX.mas_equalTo(self);
//        make.width.mas_equalTo(KSCREEN_W-30);
//        make.height.mas_equalTo(143);
////            make.center.mas_equalTo(self);
//        make.top.mas_equalTo(self.mas_top).offset(kNavHeight);
    }];
    self.bgView.cornerRadius=10;

    [self.userImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.mas_equalTo(20);
        make.size.mas_equalTo(CGSizeMake(50, 50));
    }];
    
    self.userImgView.circle=YES;
    
    
    [self.userTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.userImgView.mas_right).offset(10);
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(self.bgView.mas_top).offset(20);
        make.height.mas_equalTo(25);
    }];

    
    [self.contentLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.userImgView.mas_right).offset(10);
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(self.userTitleLab.mas_bottom).offset(0);
        make.height.mas_equalTo(25);
    }];

    [self.lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(self.bgView.mas_left).offset(15);
        make.right.mas_equalTo(self.bgView.mas_right).offset(-15);
        make.top.mas_equalTo(self.userImgView.mas_bottom).offset(10);
        make.height.mas_equalTo(.5);
    }];
    
    [self.rightBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.bottom.mas_equalTo(self.bgView.mas_bottom).offset(-10);
        make.size.mas_equalTo(CGSizeMake(36, 36));
    }];

    [self.leftBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.rightBtn.mas_left).offset(-15);
        make.bottom.mas_equalTo(self.bgView.mas_bottom).offset(-10);
        make.size.mas_equalTo(CGSizeMake(36, 36));
    }];

}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    [self setupViewsLayout];

    [self.userImgView sd_setImageWithURL:[NSURL URLWithString:@""] placeholderImage:DEFAULT_USER_HEADIMG];
    
    self.userTitleLab.text=@"哈哈哈";
}

- (void)setCurrentCallSection:(id)currentCallSection
{
    self.callSession=currentCallSection;
    
    RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:self.callSession.targetId];
    [self.userImgView emo_AFImage:userInfo.portraitUri placehoderImage:DEFAULT_USERHEAD];
    
    self.userTitleLab.text=userInfo.name;
    
    [self playAudio];
}

- (void)closeView
{
    dispatch_async(dispatch_get_main_queue(), ^{
        [UIView animateWithDuration:0.2 animations:^{
        } completion:^(BOOL finished) {
            self.hidden = YES;
        }];
    });

}



- (void)startAnimation
{
    dispatch_async(dispatch_get_main_queue(), ^{
        [UIView animateWithDuration:0.2 animations:^{
        } completion:^(BOOL finished) {
            self.hidden = NO;
        }];
    });

}

-(void)playAudio
{
    if (![self.audioPlayer isPlaying]) {
        [self.audioPlayer play];
    }
}
-(void)endPalyAudio
{
    if ([self.audioPlayer isPlaying]) {
        [self.audioPlayer stop];
    }
}

#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=WhiteColor;
    }
    return _bgView;
}
- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        [_userImgView setImage:IMAGE(@"卡片-4")];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}
- (UILabel *)userTitleLab
{
    if (!_userTitleLab)
    {
        _userTitleLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _userTitleLab;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(10) textColor:@"#717171" textAlignment:NSTextAlignmentLeft];
        _contentLab.text=@"邀请你通话";
    }
    return _contentLab;
}
- (UIView *)lineView
{
    if (!_lineView)
    {
        _lineView=[UIView new];
        _lineView.backgroundColor=FCOLOR(@"#EFEFEF");
    }
    return _lineView;
}

- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_rightBtn setImage:IMAGE(@"接通") forState:0];
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf.callSession accept:RCCallMediaAudio];
            [weakSelf endPalyAudio];
            [weakSelf closeView];

            EMOChatTalkView *talkView = [[EMOChatTalkView alloc]initWithFrame:RootVC.view.bounds PlayAudio:NO orderModel:[EMOOrderModel new]];
            talkView.currentCallSection=weakSelf.callSession;

            [RootVC.view addSubview:talkView];
            [talkView startAnimation];


        }];
    }
    return _rightBtn;
}
- (UIButton *)leftBtn
{
    if (!_leftBtn)
    {
        _leftBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_leftBtn setImage:IMAGE(@"拒接") forState:0];
        WS(weakSelf);
        [_leftBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf endPalyAudio];
            [weakSelf.callSession hangup];
            [weakSelf closeView];
        }];

    }
    return _leftBtn;
}


- (AVAudioPlayer *)audioPlayer
{
    if (!_audioPlayer) {
        NSString *path = [[NSBundle mainBundle]pathForResource:@"voip_call" ofType:@"mp3"];
        NSURL *url = [NSURL fileURLWithPath:path];
        _audioPlayer = [[AVAudioPlayer alloc]initWithContentsOfURL:url error:nil];
        // 设置播放属性
        _audioPlayer.numberOfLoops = -1; // 不循环
        [_audioPlayer prepareToPlay]; // 准备播放，加载音频文件到缓存
    }
    return _audioPlayer;
}

@end
