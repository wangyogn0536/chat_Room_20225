//
//  RCRTCMediaPlayer.h
//  RongRTCPlayer
//
//  Created by RongCloud on 2021/5/19.
//  Copyright © 2021 RongCloud. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "RCRTCMediaPlayerDefine.h"

NS_ASSUME_NONNULL_BEGIN

@interface RCRTCMediaPlayer : NSObject

/// 设置播放行为代理需要在 openWithUrl 前设置生效。
@property (nonatomic, weak) id<RCRTCMediaPlayerEventDelegate> delegate;
/// 设置播放数据 dataHandle 需要在 openWithUrl 前设置生效。
/// 并且设置了 dataHandle 后播放器默认不走内部渲染，需要用户自己处理音视频裸数据。
@property (nonatomic, weak) id<RCRTCMediaPlayerDataHandle> dataHandle;

/// 打开 mediaUrl 播放
/// @param url 支持本地 fileUrl 也支持网络媒体 Url
/// @return 0: 成功，非0: 失败
- (int)openWithUrl:(NSURL *)url;

/// 开始播放
/// @return 0: 成功，非0: 失败
- (int)play;

/// 暂停播放
/// @return 0: 成功，非0: 失败
- (int)pause;

/// 调节本地播放音量
/// @param volume 本地播放音量，取值范围从 [0 ~ 100] 默认 100
/// @return 0: 成功，非0: 失败
- (int)setVolume:(float)volume;

/// 获取当前播放音量
- (float)volume;

/// 销毁播放器
/// @return 0: 成功，非0: 失败
- (int)destroy;

/// 获取当前渲染视图，当没有调用 openWithUrl 加载资源时返回为 nil，当设置 dataHandle 时返回为 nil
- (nullable UIView *)videoView;

/// 设置播放器视图的渲染模式 默认 RCRTCVideoFillModeAspectFit
/// @return 0: 成功，非0: 失败
- (int)setRenderMode:(RCRTCVideoFillMode)mode;

/// 获取流信息数据
- (NSArray <RCRTCMediaStreamInfo *> *)getMediaStreamInfos;

@end

NS_ASSUME_NONNULL_END
