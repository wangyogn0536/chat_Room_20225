//
//  EMORoomEditTableCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomEditTableCell : EMOBaseTableCell

/** 房间详情  */
@property (nonatomic, strong) EMORoomModel   * roomDetailModel;

/** 头像  */
@property (nonatomic, copy) NSString   * cover_url;
/** 房间名称  */
@property (nonatomic, copy) NSString   * roomName;


@end

NS_ASSUME_NONNULL_END
