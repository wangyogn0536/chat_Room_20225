//
//  EMOLiveRoomUserManagerCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOBaseTableCell.h"

static NSString * const EMOLiveRoomUserManagerCellID = @"EMOLiveRoomUserManagerCellID";

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserManagerCell : EMOBaseTableCell


@property (nonatomic,assign) EMOILiveRoomUserType type;

@end

NS_ASSUME_NONNULL_END
