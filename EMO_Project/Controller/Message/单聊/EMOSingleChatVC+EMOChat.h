//
//  EMOSingleChatVC+EMOChat.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOSingleChatVC.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSingleChatVC (EMOChat)<EMORecorderToolDelegate>

#pragma mark ---- 录音全部状态的监听 以及视图的构建 切换
-(void)toDoRecord;

@end

NS_ASSUME_NONNULL_END
