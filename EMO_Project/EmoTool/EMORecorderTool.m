//
//  EMORecorderTool.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/9.
//

#import "EMORecorderTool.h"

@interface EMORecorderTool ()<AVAudioRecorderDelegate, AVAudioPlayerDelegate>

@property (nonatomic, strong) AVAudioSession *session;

/** 录音状态   */
@property (nonatomic, assign) NSInteger    recorderType;

/** 定时器 */
@property (nonatomic, strong) NSTimer *timer;

/* 录音时长 */
@property(nonatomic, assign) int    time;

//录音文件地址
@property (nonatomic, strong) NSURL *recordFileUrl;

@end

@implementation EMORecorderTool

static EMORecorderTool *instance = nil;
#pragma mark - 单例
+ (instancetype)sharedRecorder
{
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (instance == nil) {
            instance = [[self alloc] init];
        }
    });
    return instance;
}

- (void)startRecording
{
    
    // 录音时停止播放 删除曾经生成的文件
    if (_timer) {
        [self.timer invalidate];
        _timer = nil;
    }
    
    // 录音时停止播放 删除曾经生成的文件
    [self destructionRecordingFile];
    
    [self startRecordAction];
    
    // 真机环境下需要的代码
    self.session = [AVAudioSession sharedInstance];
    [self.session setCategory:AVAudioSessionCategoryPlayAndRecord error:nil];
    [self.recorder record];
    
    self.time = 0;
    
    NSTimer *timer = [NSTimer timerWithTimeInterval:1 target:self selector:@selector(updateImage) userInfo:nil repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:timer forMode:NSRunLoopCommonModes];
    [timer fire];
    self.timer = timer;
}

- (void)updateImage
{
    [self.recorder updateMeters];
    
    self.time ++ ;
    
    if ([self.delegate respondsToSelector:@selector(recorder:didstartRecoring:)])
    {
        [self.delegate recorder:self didstartRecoring: self.time];
    }

}

- (void)stopRecording
{
    if ([self.recorder isRecording])
    {
        [self.recorder stop];
    }
}

- (void)playRecordingFile
{
    [self stopRecording];// 播放时停止录音
    // 正在播放就返回
    if ([self.player isPlaying])
    {
        return;
    }
    NSError * error;
    self.player = [[AVAudioPlayer alloc] initWithContentsOfURL:self.recordFileUrl error:&error];
    self.player.delegate = self;
    [self.session setCategory:AVAudioSessionCategoryPlayback error:nil];
    [self.player play];
}

- (void)stopPlaying
{
    if (self.player.isPlaying) {
        [self.player stop];
    }
    
}

#pragma mark - 懒加载

- (void)startRecordAction{
    // 1.获取沙盒地址
    NSString *uuid = [NSString stringWithFormat:@"%ld", (long)[[NSDate date] timeIntervalSince1970]];
    NSString *path = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) lastObject];
    NSString *filePath = [path stringByAppendingPathComponent:FORMAT(@"%@.wav",uuid)];
    self.recordFileUrl = [NSURL fileURLWithPath:filePath];
    
    NSLog(@"%@", filePath);
    
    // 3.设置录音的一些参数
    NSMutableDictionary *setting = [NSMutableDictionary dictionary];
    // 音频格式
    setting[AVFormatIDKey] = @(kAudioFormatLinearPCM);
    // 录音采样率(Hz) 如：AVSampleRateKey==8000/44100/96000（影响音频的质量）
    setting[AVSampleRateKey] = @(44100);
    // 音频通道数 1 或 2
    setting[AVNumberOfChannelsKey] = @(1);
    // 线性音频的位深度  8、16、24、32
    setting[AVLinearPCMBitDepthKey] = @(16);
    //录音的质量
    setting[AVEncoderAudioQualityKey] = [NSNumber numberWithInt:AVAudioQualityHigh];

    _recorder = [[AVAudioRecorder alloc] initWithURL:self.recordFileUrl settings:setting error:NULL];
    _recorder.delegate = self;
    _recorder.meteringEnabled = YES;
    
    [_recorder prepareToRecord];
}

- (void)destructionRecordingFile
{
    [self stopRecording];
    
    [self stopPlaying];
    
    NSFileManager *fileManager = [NSFileManager defaultManager];
    if (self.recordFileUrl)
    {
        [fileManager removeItemAtURL:self.recordFileUrl error:NULL];
    }
}

#pragma mark - AVAudioRecorderDelegate
- (void)audioRecorderDidFinishRecording:(AVAudioRecorder *)recorder successfully:(BOOL)flag
{
    //录音结束
    if (_timer) {
        [self.timer invalidate];
        _timer = nil;
    }
    
    if ([self.delegate respondsToSelector:@selector(recordDidFinishRecord:)]) {
        [self.delegate recordDidFinishRecord:self.recordFileUrl];
    }
    
}

- (void)audioPlayerDecodeErrorDidOccur:(AVAudioPlayer *)player error:(NSError * __nullable)error{
    
}

#pragma mark - AVAudioPlayerDelegate
- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag
{
    //录音播放结束
    if ([self.delegate respondsToSelector:@selector(recordToolDidFinishPlay:)])
    {
        [self.delegate recordToolDidFinishPlay:self];
    }
}

@end
