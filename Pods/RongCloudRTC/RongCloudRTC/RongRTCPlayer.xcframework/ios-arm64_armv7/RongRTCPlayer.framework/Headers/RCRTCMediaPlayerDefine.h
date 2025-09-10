//
//  Header.h
//  RongRTCPlayer
//
//  Created by RongCloud on 2021/6/25.
//

#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>

typedef NS_ENUM(NSInteger, RCRTCVideoFillMode) {
    ///完整显示，填充黑边等比例填充，直到一个维度到达区域边界
    RCRTCVideoFillModeAspectFit = 0,
    ///满屏显示，等比例填充，直到填充满整个视图区域，其中一个维度的部分区域会被裁剪
    RCRTCVideoFillModeAspectFill,
    ///非均匀模式，两个维度完全填充至整个视图区域
    RCRTCVideoFillModeResize
};

typedef NS_ENUM(NSInteger, RCRTCPlaybackState) {
    ///播放器闲置状态
    RCRTCPlaybackStateIdle     = 0,
    ///播放器加载资源状态
    RCRTCPlaybackStateLoading  = 1,
    ///播放器可播放状态
    RCRTCPlaybackStatePlayAble = 2,
    ///播放器正在播放状态
    RCRTCPlaybackStatePlaying  = 3,
    ///播放器暂停状态
    RCRTCPlaybackStatePausing  = 4,
    ///播放器播放错误状态
    RCRTCPlaybackStateError    = 5,
};

typedef NS_ENUM(NSInteger, RCRTCMediaPlayerCode) {
    /// 未知错误
    RCRTCPlayerCodeUnknownError = -1,
    /// 没有错误
    RCRTCPlayerCodeNoError      = 0,
    /// 参数错误
    RCRTCPlayerCodeParamsError  = 1,
    /// 播放器内部错误
    RCRTCPlayerCodeInnerError   = 2,
};

@class RCRTCMediaPlayer;

NS_ASSUME_NONNULL_BEGIN

@interface RCRTCMediaPlayerVideoFrame : NSObject
/// 视频的编码格式 NV12 或者 i420
@property (nonatomic, assign) OSType pixelFormatType;
/// 视频的宽度(px)
@property (nonatomic, assign) int width;
/// 视频的高度(px)
@property (nonatomic, assign) int height;
/// 对 YUV 数据，表示 Y 缓冲区的行跨度
@property (nonatomic, assign) int yStride;
/// 对 YUV 数据，表示 U 缓冲区的行跨度
@property (nonatomic, assign) int uStride;
/// 对 YUV 数据，表示 V 缓冲区的行跨度
@property (nonatomic, assign) int vStride;
/// 对 YUV 数据，表示 Y 缓冲区的指针
@property (nonatomic, assign) uint8_t* _Nullable yBuffer;
/// 对 YUV 数据，表示 U 缓冲区的指针
@property (nonatomic, assign) uint8_t* _Nullable uBuffer;
/// 对 YUV 数据，表示 V 缓冲区的指针
@property (nonatomic, assign) uint8_t* _Nullable vBuffer;

@end

@interface RCRTCMediaPlayerAudioFrame : NSObject
/// 采样率
@property (nonatomic, assign) UInt32 sampleRateHz;
/// 声道数量(如果是立体声，数据是交叉的)。
@property (nonatomic, assign) UInt32 channels;
/// 每个声道的采样点数。
@property (nonatomic, assign) UInt32 samplesPerChannel;
/// 每个采样点的字节数: 对于 PCM 来说，一般使用 16 bit，即两个字节。
@property (nonatomic, assign) UInt32 bytesPerSample;
/// 缓存区数据起始地址
@property (nonatomic, assign) void* _Nullable buffer;
/// 缓存区数据大小 bufferSize = samplesPerChannel × channels × bytesPerSample。
@property (nonatomic, assign) UInt32 bufferSize;
/// 外部音频帧的渲染时间戳。
/// 你可以使用该时间戳还原音频帧顺序；在有视频的场景中（包含使用外部视频源的场景），该参数可以用于实现音视频同步
@property (nonatomic, assign) UInt64 renderTimeMs;

@end

@interface RCRTCMediaStreamInfo : NSObject
/// 视频帧率
@property (nonatomic, assign) int videoFps;
/// 视频解码器
@property (nonatomic,   copy) NSString *vdec;
/// 视频码率(bps)
@property (nonatomic, assign) int videoBitrate;
/// 音频码率(bps)
@property (nonatomic, assign) int audioBitrate;
/// 视频宽度(pixel)
@property (nonatomic, assign) int videoPixelWidth;
/// 视频高度(pixel)
@property (nonatomic, assign) int videoPixelHeight;
/// 音频采样率(Hz)
@property (nonatomic, assign) int audioSampleRate;
/// 声道数
@property (nonatomic, assign) int audioChannel;

@end

@protocol RCRTCMediaPlayerEventDelegate <NSObject>

@optional
/// 播放状态变更回调
/// @param player 播放器实例
/// @param state RCRTCPlaybackState
- (void)onPlayer:(RCRTCMediaPlayer *)player didChangedState:(RCRTCPlaybackState)state;

/// 视频分辨率变更通知
/// @param player 播放器实例
/// @param size 变化后的分辨率
- (void)onPlayer:(RCRTCMediaPlayer *)player didChangedVideoSize:(CGSize)size;

/// 获取 SEI 数据
/// @param player 播放器实例
/// @param data SEI 内容
- (void)onPlayer:(RCRTCMediaPlayer *)player handleSEIData:(NSString *)data;

/// 发生错误通知
/// @param player 播放器实例
/// @param errCode 错误码
- (void)onPlayer:(RCRTCMediaPlayer *)player didOccurError:(NSInteger)errCode;

/// 音频渲染第一帧
/// @param player 播放器实例
- (void)onFirstAudioFrameRenderWithPlayer:(RCRTCMediaPlayer *)player;

/// 视频渲染第一帧
/// @param player 播放器实例
- (void)onFirstVideoFrameRenderWithPlayer:(RCRTCMediaPlayer *)player;

@end

@protocol RCRTCMediaPlayerDataHandle <NSObject>

@optional;
/// 获取视频流数据，硬解码，NV12
/// @param player 播放器实例
/// @param videoFrame 视频帧
- (void)onPlayer:(RCRTCMediaPlayer *)player handleVideoFrame:(RCRTCMediaPlayerVideoFrame *)videoFrame;

/// 获取音频流数据
/// @param player 播放器实例
/// @param audioFrame 音频帧
- (void)onPlayer:(RCRTCMediaPlayer *)player handleAudioFrame:(RCRTCMediaPlayerAudioFrame *)audioFrame;

@end

NS_ASSUME_NONNULL_END
