//
//  EMOEmoStatesView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOEmoStatesViewBlock)(NSInteger selectIndex);

@interface EMOEmoStatesView : EMOSheetAnimationView

@property(nonatomic,copy)EMOEmoStatesViewBlock selectBlock;

@end

NS_ASSUME_NONNULL_END
