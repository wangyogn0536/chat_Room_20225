//
//  EMORoomChatInputView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomChatInputView : EMOBaseView

- (void)inputAction:(NSString *)atName isEmoji:(BOOL)isEmoji;

- (void)lockPwdInputAction:(NSString *)lockStr ID:(NSInteger)ID;

@end

NS_ASSUME_NONNULL_END
