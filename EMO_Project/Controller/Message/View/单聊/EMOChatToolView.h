//
//  EMOChatToolView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/5.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOChatToolView : EMOSheetAnimationView

/** <#statements#>  */
@property (nonatomic, copy) void(^buttonClickActionBlock) (NSString *title);

@end

NS_ASSUME_NONNULL_END
