//
//  EMORecordPlayManager.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import <Foundation/Foundation.h>
#import <AVFoundation/AVFoundation.h>
#import <MediaPlayer/MediaPlayer.h>

NS_ASSUME_NONNULL_BEGIN
typedef void (^CompleteBlock)(NSError *error);

@interface EMORecordPlayManager : NSObject<AVAudioPlayerDelegate>

@property(nonatomic, weak) UIImageView   * imgView;

@property (nonatomic , assign) BOOL isPlaying;

@property (nonatomic , strong) AVAudioPlayer *player;
@property (nonatomic , copy) CompleteBlock complete;
@property (nonatomic ,strong) NSData *currentPlayData;

@property (nonatomic ,strong) NSString *currentPlayUrl;


+ (instancetype)instance;

- (void)playWithUrlStr:(NSData *)playData success:(void(^)(BOOL success))success complete:(CompleteBlock)complete;

- (void)playSKillWithUrlStr:(NSData *)playData success:(void(^)(BOOL success,double duration))success complete:(CompleteBlock)complete;

- (void)stop;

@end

NS_ASSUME_NONNULL_END
