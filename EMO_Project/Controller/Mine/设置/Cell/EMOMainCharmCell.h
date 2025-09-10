//
//  EMOMainCharmCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMainCharmCell : EMOBaseTableCell

/** <#statements#>  */
@property (nonatomic, strong) EMOUserBindModel   * bindModel;
/** <#statements#>  */
@property (nonatomic, strong) EMOAccountBindModel   * accountModel;

@property (nonatomic, assign) CGFloat   charmValue;

@end

NS_ASSUME_NONNULL_END
