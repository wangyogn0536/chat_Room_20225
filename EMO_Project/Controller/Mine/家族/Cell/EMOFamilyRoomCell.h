//
//  EMOFamilyRoomCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/4/6.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOFamilyRoomCell : EMOBaseTableCell


@property (nonatomic, strong) EMOFamilyModel   * fModel;

@property (nonatomic, strong) NSMutableArray   * room_list;

@end

NS_ASSUME_NONNULL_END
