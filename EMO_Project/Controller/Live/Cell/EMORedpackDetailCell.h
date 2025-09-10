//
//  EMORedpackDetailCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORedpackDetailCell : EMOBaseTableCell

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isSend;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    type;

/** <#statements#>  */
@property (nonatomic, strong) EMORedpakeModel   * model;

@property (weak, nonatomic) IBOutlet UIImageView *imgView;

@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cons_w;

@end

NS_ASSUME_NONNULL_END
