//
//  EMOYuJianRecordView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOYuJianRecordView.h"


@interface EMOYuJianRecordView ()

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * timeLab;

@property(nonatomic,strong)UIButton * resetBtn;

@property(nonatomic,strong)UIButton * recordBtn;

@property (nonatomic, strong) dispatch_source_t timer;


@property (nonatomic, strong) NSDate *recordStartTime;
@property (nonatomic, strong) NSTimer *recordTimer;
@property (nonatomic, strong) AVAudioRecorder *recorder;
@property (nonatomic, assign) NSInteger    times;

@property (nonatomic, assign) NSInteger    recordIndex;


@end

@implementation EMOYuJianRecordView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self creatViewSubViews];
        self.recordIndex = 0;

    }
    return self;
}
-(void)creatViewSubViews
{
    
    [self addSubview:self.titleLab];
    self.titleLab.sd_layout
    .leftSpaceToView(self, 18)
    .topSpaceToView(self, 10)
    .heightIs(20);
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];
    
    [self addSubview:self.timeLab];
    self.timeLab.sd_layout
    .rightSpaceToView(self, 20)
    .leftSpaceToView(self, 20)
    .topSpaceToView(self.titleLab, 20)
    .heightIs(19);
    
    [self addSubview:self.recordBtn];
    self.recordBtn.sd_layout
    .topSpaceToView(self.timeLab, 15)
    .centerXEqualToView(self)
    .heightIs(80)
    .widthEqualToHeight();

    [self addSubview:self.resetBtn];
    self.resetBtn.sd_layout
    .rightSpaceToView(self.recordBtn, 20)
    .centerYEqualToView(self.recordBtn)
    .heightIs(80)
    .widthIs(90);

    [self.resetBtn setHidden:YES];
}

- (void)setPathStr:(NSString *)pathStr
{
    _pathStr=pathStr;
    self.recordIndex = 2;
    [self changeRecordTimeDuration];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];
        [self.resetBtn setHidden:NO];
//        [self.timeLab setHidden:YES];
    });

}
// 播放录音
- (void)playRecordAction {
    
    WS(weakSelf);
    if (EMORecordPlayManager.instance.currentPlayUrl.length > 0) {
        
        self.recordIndex = 2;
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];
        });

        EMORecordPlayManager.instance.currentPlayUrl = @"";
        [EMORecordPlayManager.instance stop];
        [self stopTime];
        [self changeRecordTimeDuration];
        return;
    }
    [self.recordBtn setImage:IMAGE(@"skill_playing") forState:0];

    NSURL * pathUrl;
    if ([self.pathStr containsString:@"http"])
    {
        pathUrl=[NSURL URLWithString:self.pathStr];
    }else
    {
        pathUrl=[NSURL fileURLWithPath:self.pathStr];
    }

    [EMORecordPlayManager.instance playSKillWithUrlStr:[NSData dataWithContentsOfURL:pathUrl] success:^(BOOL success, double duration) {
        if (success)
        {
            EMORecordPlayManager.instance.currentPlayUrl = weakSelf.pathStr;

            [weakSelf countDownWithAllSecond:duration perSecond:^(NSInteger second) {
                if(second >= 60){
                    weakSelf.timeLab.text = FORMAT(@"01:00");
                }else
                {
                    weakSelf.timeLab.text = second < 10?  FORMAT(@"00:0%.0ld",(long)second):FORMAT(@"00:%.0ld",(long)second);
                }

            } end:^{
                [weakSelf changeRecordTimeDuration];
            }];
        }else
        {
            HUD(@"播放失败");
            weakSelf.recordIndex = 2;
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];
            });

            EMORecordPlayManager.instance.currentPlayUrl = @"";

        }
    } complete:^(NSError * _Nonnull error) {
        
        weakSelf.recordIndex = 2;
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];
        });

        EMORecordPlayManager.instance.currentPlayUrl = @"";
    }];
}

- (void)countDownWithAllSecond:(NSInteger)allSecond perSecond:(void(^)(NSInteger second))perSecond end:(void(^)(void))end {
    if (allSecond == 0) {
        return;
    }
    __block NSInteger timeout = allSecond;
    dispatch_queue_t queue = dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0);
    _timer = dispatch_source_create(DISPATCH_SOURCE_TYPE_TIMER, 0, 0,queue);
    
    dispatch_source_set_timer(_timer,dispatch_walltime(NULL, 0),1.0 * NSEC_PER_SEC, 0);
    dispatch_source_set_event_handler(_timer, ^{
        if(timeout <= 0){
            dispatch_source_cancel(self->_timer);
            dispatch_async(dispatch_get_main_queue(), ^{
                if (end) {
                    end();
                }
            });
        } else {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (perSecond) {
                    perSecond(timeout);
                }
                timeout --;
            });
        }
    });
    dispatch_resume(_timer);
}
- (void)stopTime
{
    if (_timer) {
        dispatch_source_cancel(_timer);
        _timer = nil;
    }
}

#pragma mark ---- 录音全部状态的监听 以及视图的构建 切换
-(void)toDoRecord
{
    WS(weakSelf);
    [EMOCheckTool soundAuthorizationStatusAuthorized:^{
        weakSelf.recordStartTime = [NSDate date];
        [weakSelf startRecord];

    } restricted:^{
        [EMOCommenMethods showAlertTitle:@"无法访问麦克风" message:@"请打开您的麦克风权限" cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
            UIApplication *app = [UIApplication sharedApplication];
            NSURL *settingsURL = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
            if ([app canOpenURL:settingsURL]) {
                [app openURL:settingsURL options:nil completionHandler:nil];
            }
        }];

    }];
}

- (void)startRecord
{
    AVAudioSession *session = [AVAudioSession sharedInstance];
    NSError *error = nil;
    [session setCategory:AVAudioSessionCategoryPlayAndRecord error:&error];
    [session setActive:YES error:&error];

    //设置参数
    // 3.设置录音的一些参数
    NSMutableDictionary *setting = [NSMutableDictionary dictionary];
    // 音频格式
    setting[AVFormatIDKey] = @(kAudioFormatLinearPCM);
    // 录音采样率(Hz) 如：AVSampleRateKey==8000/44100/96000（影响音频的质量）
    setting[AVSampleRateKey] = @(11025);
    // 音频通道数 1 或 2
    setting[AVNumberOfChannelsKey] = @(2);
    // 线性音频的位深度  8、16、24、32
    setting[AVLinearPCMBitDepthKey] = @(16);
    //录音的质量
    setting[AVEncoderAudioQualityKey] = [NSNumber numberWithInt:AVAudioQualityHigh];
    

    NSString *uuid = [NSString stringWithFormat:@"%ld", (long)[[NSDate date] timeIntervalSince1970]];
    NSString *path = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) lastObject];
    NSString *filePath = [path stringByAppendingPathComponent:FORMAT(@"%@.MP3",uuid)];
    NSURL *url = [NSURL fileURLWithPath:filePath];
    
    AVAudioRecorder *recorder = [[AVAudioRecorder alloc] initWithURL:url settings:setting error:nil];
    recorder.meteringEnabled = YES;

    if ([recorder prepareToRecord] == YES){
        recorder.meteringEnabled = YES;
        [recorder record];
        
    }else {
        NSLog(@"FlyElephant--初始化录音失败");
        self.recordIndex = 0;
        [self.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];

        return;
    }
    self.recorder = recorder;
    self.times = 0;
    self.recordTimer = [NSTimer scheduledTimerWithTimeInterval:1 target:self selector:@selector(recordTick:) userInfo:nil repeats:YES];
}

- (void)recordTick:(NSTimer *)timer{

    NSTimeInterval interval = self.recorder.currentTime;

    if(interval >= 60){
        self.pathStr  = [self stopRecord];
        long long length = [self fileSizeAtPath:self.pathStr];
        float ff = length/1024.0/1024.0;
    
        NSLog(@"fileSizeAtPath== %.2f",ff);

        [self.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];
        [self changeRecordTimeDuration];
        self.timeLab.text = FORMAT(@"%.0f''",self.recorder.currentTime);
    }
    self.timeLab.text = interval < 10?  FORMAT(@"00:0%.0f",interval):FORMAT(@"00:%.0f",interval);
    
    self.times ++;
}

- (NSString *)stopRecord
{
    if(self.recordTimer){
        [self.recordTimer invalidate];
        self.recordTimer = nil;
    }
    if([self.recorder isRecording]){
        [self.recorder stop];
    }
    return self.recorder.url.path;
}

-(void)invalidateRecord
{
    if(self.recordTimer){
        [self.recordTimer invalidate];
        self.recordTimer = nil;
    }
    if([self.recorder isRecording]){
        [self.recorder stop];
    }
}
-(void)recordAction
{
    if (self.actionBlock)
    {
        self.actionBlock();
    }
    if (self.recordIndex == 0) {
        
        [self.recordBtn setImage:IMAGE(@"EMO_mine_32") forState:0];
        self.recordIndex = 1;
        [self toDoRecord];
        return;
    }
    
    if (self.recordIndex == 1) {
        
        if (self.recorder.currentTime <= 10.0) {

            HUD(@"录制时间需要在十秒以上");
            
            return;
//            [self stopRecord];
//            HUD(@"录制时间需要在十秒以上");
//            [self.recordBtn setImage:IMAGE(@"EMO_mine_33") forState:0];
//            self.recordIndex = 0;
//            self.timeLab.text = @"00:00";

            
        }else{
            self.pathStr  = [self stopRecord];
            [self changeRecordTimeDuration];

            long long length = [self fileSizeAtPath:self.pathStr];
            float ff = length/1024.0/1024.0;
        
            NSLog(@"fileSizeAtPath== %.2f",ff);

            [self.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];
            [self.resetBtn setHidden:NO];

            self.recordIndex = 2;
        }
        return;
                
    }
    if (self.recordIndex == 2) {
        
        [self playRecordAction];
        return;
    }

    if (self.recordIndex == 3) {
        
        if (EMORecordPlayManager.instance.currentPlayUrl.length > 0) {
            EMORecordPlayManager.instance.currentPlayUrl = @"";
        }
        self.recordIndex = 2;
        dispatch_async(dispatch_get_main_queue(), ^{
            [self.recordBtn setImage:IMAGE(@"EMO_mine_34") forState:0];
        });

        [self stopTime];
        [EMORecordPlayManager.instance stop];
    }

}

- (long long)fileSizeAtPath:(NSString*)filePath{

    NSFileManager * manager = [NSFileManager defaultManager];

    if ([manager fileExistsAtPath:filePath]){

        return [[manager attributesOfItemAtPath:filePath error:nil] fileSize];

    }

    return 0;

}


- (void)videoDeleteAction {
    self.pathStr = @"";
    
    [EMORecordPlayManager.instance stop];
    EMORecordPlayManager.instance.currentPlayUrl = @"";

    [self stopTime];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.resetBtn setHidden:YES];

        [self.recordBtn setImage:IMAGE(@"EMO_mine_33") forState:0];
        self.recordIndex=0;
        self.timeLab.text=@"00:00";
        [self.timeLab setHidden:NO];
    });


}


-(void)changeRecordTimeDuration
{
    
    NSURL * pathUrl;
    if ([self.pathStr containsString:@"http"])
    {
        pathUrl=[NSURL URLWithString:self.pathStr];
    }else
    {
        pathUrl=[NSURL fileURLWithPath:self.pathStr];
    }

    NSError *error;
    AVAudioPlayer *audioPlayer = [[AVAudioPlayer alloc]initWithData:[NSData dataWithContentsOfURL:pathUrl] error:&error];
    double duration = audioPlayer.duration;

    if(duration >= 60){
        self.timeLab.text = FORMAT(@"01:00");
    }else
    {
        self.timeLab.text = duration < 10?  FORMAT(@"00:0%.0f",duration):FORMAT(@"00:%.0f",duration);
    }

}
#pragma mark lazy


- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(15) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"声音资料";
    }
    return _titleLab;
}

- (UILabel *)timeLab
{
    if (!_timeLab)
    {
        _timeLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#999999" textAlignment:NSTextAlignmentCenter];
        _timeLab.text=@"00:00";
    }
    return _timeLab;
}
- (UIButton *)resetBtn
{
    if (!_resetBtn) {
        _resetBtn=[UIButton buttonWithTitle:@"重新录制" titleColor:@"#916BFE" font:PFSCRegular(13)];
        [_resetBtn setImage:IMAGE(@"EMO_mine_36") forState:UIControlStateNormal];
        
        [_resetBtn setImagePositionWithType:SSImagePositionTypeTop spacing:10];
        WS(weakSelf);
        [_resetBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf videoDeleteAction];
        }];
    }
    return _resetBtn;
}

- (UIButton *)recordBtn
{
    if (!_recordBtn) {
        _recordBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_recordBtn setImage:IMAGE(@"EMO_mine_33") forState:UIControlStateNormal];
        WS(weakSelf);
        [_recordBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf recordAction];
        }];
    }
    return _recordBtn;
}



@end
