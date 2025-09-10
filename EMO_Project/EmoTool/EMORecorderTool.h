//
//  EMORecorderTool.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/9.
//

#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>

NS_ASSUME_NONNULL_BEGIN

@class EMORecorderTool;
@protocol EMORecorderToolDelegate <NSObject>

@optional

// 正在录音
- (void)recorder:(EMORecorderTool *)recorder didstartRecoring:(int)no;

// 录音播放结束
- (void)recordToolDidFinishPlay:(EMORecorderTool *)recorder;

// 录音结束
- (void)recordDidFinishRecord:(NSURL *)recordFileUrl;

@end

@interface EMORecorderTool : NSObject

//录音工具的单例
+ (instancetype)sharedRecorder;

//开始录音
- (void)startRecording;

//停止录音
- (void)stopRecording;

//播放录音文件
- (void)playRecordingFile;

//停止播放录音文件
- (void)stopPlaying;

//销毁录音文件
- (void)destructionRecordingFile;

//播放器对象
@property (nonatomic, strong) AVAudioPlayer *player;

//录音对象
@property (nonatomic, strong) AVAudioRecorder *recorder;

//更新图片的代理
@property (nonatomic, assign) id<EMORecorderToolDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
