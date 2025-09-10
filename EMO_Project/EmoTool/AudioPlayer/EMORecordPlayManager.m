//
//  EMORecordPlayManager.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMORecordPlayManager.h"

@implementation EMORecordPlayManager

static id instance;
+ (instancetype)instance {
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        if (instance == nil) {
            instance = [[self alloc] init];
        }
    });
    return instance;
}
///单独拆出来一个做技能认证模仿回馈时长
- (void)playSKillWithUrlStr:(NSData *)playData success:(void(^)(BOOL success,double duration))success complete:(CompleteBlock)complete
{    NSLog(@"AVAudioSession播放--------");
    [self stop];
    AVAudioSession *audioSession = [AVAudioSession sharedInstance];
    [audioSession setCategory:AVAudioSessionCategoryPlayback error:nil];
    _complete = complete;
    NSError *error;
    self.player = [[AVAudioPlayer alloc]initWithData:playData error:&error];
    double duration = self.player.duration;

    if (error) {
        if (success)  success(NO,0);
        self.isPlaying=NO;
        return;
    }else {
        if (success)  success(YES,duration);
        self.isPlaying=YES;
        self.player.delegate = self;
        [self.player prepareToPlay];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.player play];
        });
    }
}


- (void)playWithUrlStr:(NSData *)playData success:(void(^)(BOOL success))success complete:(CompleteBlock)complete
{    NSLog(@"AVAudioSession播放--------");
    [self stop];
    AVAudioSession *audioSession = [AVAudioSession sharedInstance];
    [audioSession setCategory:AVAudioSessionCategoryPlayback error:nil];
    _complete = complete;
    NSError *error;
    self.player = [[AVAudioPlayer alloc]initWithData:playData error:&error];
    double duration = self.player.duration;

    if (error) {
        if (success)  success(NO);
        self.isPlaying=NO;
        return;
    }else {
        if (success)  success(YES);
        self.isPlaying=YES;
        self.player.delegate = self;
        [self.player prepareToPlay];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [self.player play];
        });
    }
}

- (void)audioPlayerDidFinishPlaying:(AVAudioPlayer *)player successfully:(BOOL)flag {
    self.isPlaying=NO;
    if (self.complete) {
        self.complete(nil);
    }
}

- (void)stop {
    self.isPlaying=NO;
    [self.player stop];
    self.player = nil;
}


@end
