//
//  EMOAnimationManager.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/8.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOAnimationManager : NSObject

+ (instancetype)shared;

- (void)fullServiceGift:(EMORoomChatModel *)model;

// 移除所有待播放的全服礼物动画
- (void)fullServiceRemoveGifts;

@end

NS_ASSUME_NONNULL_END
