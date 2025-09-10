//
//  EMORedDetailController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/18.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORedDetailController : EMOBaseController

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    redpakg_id;
/** 是否自己发出的  */
@property (nonatomic, assign) BOOL    isSend;

@end

NS_ASSUME_NONNULL_END
