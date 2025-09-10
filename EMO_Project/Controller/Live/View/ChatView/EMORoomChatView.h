//
//  EMORoomChatView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN
@class EMORoomChatModel;
@interface EMORoomChatView : EMOBaseView

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfo   * userInfo;

- (void)addNewMessage:(EMORoomChatModel *)model;

- (void)collectMessageMove:(EMORoomChatModel *)model;

- (void)refreshChatList;

// 关闭公屏
- (void)closeScreenChat;

@end

NS_ASSUME_NONNULL_END
