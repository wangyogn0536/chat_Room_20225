//
//  EMOPositiveTableViewCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseTableCell.h"

#import "EMOBannerModel.h"

NS_ASSUME_NONNULL_BEGIN

static NSString *const EMOPositiveTableViewCellID = @"EMOPositiveTableViewCellID";

@interface EMOPositiveTableViewCell : EMOBaseTableCell

@property(nonatomic,strong)EMOBannerModel * bannerModel;
@end

NS_ASSUME_NONNULL_END
