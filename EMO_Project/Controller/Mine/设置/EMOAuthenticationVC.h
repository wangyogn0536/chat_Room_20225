//
//  EMOAuthenticationVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOAuthenticationVC : EMOBaseController

@property (copy, nonatomic) NSString *accessToken;

/// <#statements#>
@property (nonatomic, copy) NSString   * nameStr;
@property (nonatomic, copy) NSString   * numberStr;


@end

NS_ASSUME_NONNULL_END
