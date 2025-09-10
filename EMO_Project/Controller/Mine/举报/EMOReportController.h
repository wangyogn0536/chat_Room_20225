//
//  EMOReportController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOReportController : EMOBaseController

/** 是否举报房间 yes  / no */
@property (nonatomic, assign) BOOL    isRoom;
/** id  */
@property (nonatomic, assign) NSInteger    user_id;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    room_id;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * titleStr;
/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfo   * userModel;


@end

NS_ASSUME_NONNULL_END
