//
//  EMOVersionUpdateView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOBaseAlertView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOVersionUpdateView : EMOBaseAlertView

- (void)updateDetail:(NSString *)detailStr url:(NSString *)downloadUrl status:(BOOL)status;

@end

NS_ASSUME_NONNULL_END
