//
//  EMOSingleChatVC+EMOTool.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import "EMOSingleChatVC.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSingleChatVC (EMOTool)

- (void)updateConversation:(NSArray *)msgs isRefresh:(BOOL)isRefresh callBack:(void(^)(void))callBlack;

- (void)handlerChatMessage:(RCMessage*)msg shouldRefresh:(BOOL)isRefresh image:(UIImage *)image isNewMsg:(BOOL)isNewMsg;

//发送阅读回执
-(void)sendMessageReadStatus;


@end

NS_ASSUME_NONNULL_END
