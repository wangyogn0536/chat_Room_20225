//
//  EMOMineFamilyCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/13.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMineFamilyCell : EMOBaseTableCell

/// <#statements#>
@property (nonatomic, strong) EMOFamilyModel   * fModel;
/// <#statements#>
@property (nonatomic, strong) NSMutableArray   * dataArr;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    number;

@end

NS_ASSUME_NONNULL_END
