//
//  EMOYuJianCommentView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOYuJianCommentViewBlock)(void);

@interface EMOYuJianCommentView : EMOSheetAnimationView

@property(nonatomic,copy)EMOYuJianCommentViewBlock actionBlock;

@end

NS_ASSUME_NONNULL_END
