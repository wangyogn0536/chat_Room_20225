//
//  EMORoomMusicView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMORoomBaseMusicView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomMusicView : EMORoomBaseMusicView

- (void)showMusicWith:(UIView *)view;

// 播放完毕
- (void)playEndAction;

/** 音乐集合  */
@property (nonatomic, strong) NSMutableArray   * musicArr;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    play_id;

- (void)removeMusicIndex:(NSInteger)ID;

@end

NS_ASSUME_NONNULL_END
