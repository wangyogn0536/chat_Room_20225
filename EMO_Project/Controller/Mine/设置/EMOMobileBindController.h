//
//  EMOMobileBindController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMobileBindController : EMOBaseController

/** 是否绑定手机  */
@property (nonatomic, assign) BOOL    is_mobile;
/** 手机号  */
@property (nonatomic, copy) NSString   * mobile;

@end

NS_ASSUME_NONNULL_END
