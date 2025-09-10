//
//  EMORoomRowWheatCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomRowWheatCell : EMOBaseTableCell

@property (nonatomic, assign) NSInteger    wheat;

/** 是否管理或主持  */
@property (nonatomic, assign) NSInteger    manager;

@end

NS_ASSUME_NONNULL_END
