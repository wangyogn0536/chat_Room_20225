//
//  EMORecommentUserCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseTableCell.h"

@class EMORecomentUserModel;

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMORecommentUserCellBlock)(EMORecomentUserModel * model,NSString * textStr);
static NSString *const EMORecommentUserCellID = @"EMORecommentUserCellID";

@interface EMORecommentUserCell : EMOBaseTableCell

@property(nonatomic,copy)EMORecommentUserCellBlock recommentBlock;

@property(nonatomic,strong)EMORecomentUserModel * model;

@end

NS_ASSUME_NONNULL_END
