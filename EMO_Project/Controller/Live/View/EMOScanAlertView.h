//
//  EMOScanAlertView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseAlertView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOScanAlertView : EMOBaseAlertView

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    eid;

- (void)alertResult:(NSDictionary *)dict;

@end

NS_ASSUME_NONNULL_END
