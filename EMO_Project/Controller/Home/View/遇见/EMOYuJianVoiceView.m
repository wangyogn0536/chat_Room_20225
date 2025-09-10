//
//  EMOYuJianVoiceView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOYuJianVoiceView.h"

@interface EMOYuJianVoiceView ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * playImgView;

@property(nonatomic,strong)UIImageView * voiceImgView;
@property(nonatomic,strong)UILabel * durationLab;


@end

@implementation EMOYuJianVoiceView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=FCOLOR(@"#7A70FE");
        [self addSubview:self.bgView];
        self.bgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mycpvoicebk")];
        imgView.contentMode = 2;
        [self.bgView addSubview:imgView];
        imgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);

    
        [self.bgView addSubview:self.playImgView];
        [self.bgView addSubview:self.voiceImgView];
//        [self.bgView addSubview:self.durationLab];
        
        self.playImgView.sd_layout
        .centerYEqualToView(self.bgView)
        .leftSpaceToView(self.bgView,10)
        .heightIs(10)
        .widthIs(10);
        
        self.voiceImgView.sd_layout
        .centerYEqualToView(self.bgView)
        .leftSpaceToView(self.playImgView,10)
        .heightIs(8)
        .widthIs(20);

        self.durationLab.sd_layout
        .leftSpaceToView(self.voiceImgView,5)
        .rightSpaceToView(self.bgView,10)
        .centerYEqualToView(self.bgView)
        .heightIs(20);

    }
    return self;
}

// 播放录音
- (void)playRecordAction {
    
    WS(weakSelf);
    if (EMORecordPlayManager.instance.currentPlayUrl.length > 0) {
        
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.playImgView setImage:IMAGE(@"myvoiceplay")];
        });

        EMORecordPlayManager.instance.currentPlayUrl = @"";
        [EMORecordPlayManager.instance stop];
        return;
    }
    [self.playImgView setImage:IMAGE(@"myvoicezanting")];

    NSURL * pathUrl;
    if ([self.voiceUrl containsString:@"http"])
    {
        pathUrl=[NSURL URLWithString:self.voiceUrl];
    }else
    {
        pathUrl=[NSURL fileURLWithPath:self.voiceUrl];
    }
    [EMORecordPlayManager.instance playWithUrlStr:[NSData dataWithContentsOfURL:pathUrl] success:^(BOOL success) {
        if (success)
        {
            EMORecordPlayManager.instance.currentPlayUrl = weakSelf.voiceUrl;

        }else
        {
            HUD(@"播放失败");
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.playImgView setImage:IMAGE(@"myvoiceplay")];
            });

            EMORecordPlayManager.instance.currentPlayUrl = @"";

        }
    } complete:^(NSError * _Nonnull error) {
        
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.playImgView setImage:IMAGE(@"myvoiceplay")];
        });

        EMORecordPlayManager.instance.currentPlayUrl = @"";
    }];
}

-(void)stopPlay
{
    [EMORecordPlayManager.instance stop];
    EMORecordPlayManager.instance.currentPlayUrl = @"";
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.playImgView setImage:IMAGE(@"myvoiceplay")];
    });

}
- (void)setVoiceUrl:(NSString *)voiceUrl
{
    _voiceUrl=voiceUrl;
    
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        [self changeRecordTimeDuration];
    });
}
-(void)changeRecordTimeDuration
{
    
    NSURL * pathUrl;
    if ([self.voiceUrl containsString:@"http"])
    {
        pathUrl=[NSURL URLWithString:self.voiceUrl];
    }else
    {
        pathUrl=[NSURL fileURLWithPath:self.voiceUrl];
    }

    NSError *error;
    AVAudioPlayer *audioPlayer = [[AVAudioPlayer alloc]initWithData:[NSData dataWithContentsOfURL:pathUrl] error:&error];
    double duration = audioPlayer.duration;

    dispatch_async(dispatch_get_main_queue(), ^{
        self.durationLab.text =FORMAT(@"%.f''",duration);
    });

}

- (UIImageView *)playImgView
{
    if (!_playImgView)
    {
        _playImgView=[[UIImageView alloc]initWithImage:IMAGE(@"myvoiceplay")];
        _playImgView.contentMode=UIViewContentModeScaleAspectFit;
        _playImgView.clipsToBounds=YES;
    }
    return _playImgView;
}

- (UIImageView *)voiceImgView
{
    if (!_voiceImgView)
    {
        _voiceImgView=[[UIImageView alloc]initWithImage:IMAGE(@"myyinbo")];
        _voiceImgView.contentMode=UIViewContentModeScaleAspectFill;
        _voiceImgView.clipsToBounds=YES;

    }
    return _voiceImgView;
}
- (UILabel *)durationLab
{
    if (!_durationLab)
    {
        _durationLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
    }
    return _durationLab;
}
- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        WS(weakSelf);
        [_bgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf playRecordAction];
        }];

    }
    return _bgView;
}
@end
