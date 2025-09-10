//
//  EMOUserDetailController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOBaseUserDetailVC.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserDetailController : EMOBaseUserDetailVC 

/** 用户 id  */
@property (nonatomic, assign) NSInteger    user_id;
/** <#statements#>  */
@property (nonatomic, assign) BOOL    isChatCom;

@end

NS_ASSUME_NONNULL_END
