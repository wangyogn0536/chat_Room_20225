//
//  EMOChatTransferView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/5.
//

#import "EMOBaseAlertView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOChatTransferView : EMOBaseAlertView

/** <#statements#>  */
@property (nonatomic, copy) void(^transferClcikBlock) (NSInteger count , NSInteger user_id);
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    user_id;


@end

NS_ASSUME_NONNULL_END
