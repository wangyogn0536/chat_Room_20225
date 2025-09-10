//
//  EMOImageVerificationView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/14.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN
typedef void(^EMOImageVerificationViewBlock)(NSString * codeStr,NSString * codeUuidStr);

@interface EMOImageVerificationView : EMOBaseView

@property(nonatomic, copy) EMOImageVerificationViewBlock finishBlock;

- (void)show;

@end

NS_ASSUME_NONNULL_END
