//
//  EMORoomPassWordView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOBaseAlertView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomPassWordView : EMOBaseAlertView

/** <#statements#>  */
@property (nonatomic, copy) void(^passwordCallBack) (NSString   *pwdStr);

- (instancetype)initWithFrame:(CGRect)frame edit:(BOOL)isEdit;

@end

NS_ASSUME_NONNULL_END
