//
//  EMOChatModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOChatModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, strong) RCMessage   * msg;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * time;
/** <#statements#>  */
@property (nonatomic, assign) BOOL    isDate;
/** <#statements#>  */
@property (nonatomic, strong) UIImage   * image;
/** 1发送失败  */
@property (nonatomic, assign) NSInteger    type;


@end

NS_ASSUME_NONNULL_END
