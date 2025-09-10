//
//  EMOChannelModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/24.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOChannelModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * name;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    channel_id;
/** <#statements#>  */
@property (nonatomic, copy) NSArray<EMOHomeRoomModel *>    * room_list;

@end

NS_ASSUME_NONNULL_END
