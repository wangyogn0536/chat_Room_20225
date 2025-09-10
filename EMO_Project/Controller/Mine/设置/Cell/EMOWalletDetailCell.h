//
//  EMOWalletDetailCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOWalletDetailCell : EMOBaseTableCell
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *peiceLab;
@property (weak, nonatomic) IBOutlet UILabel *typeLab;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;

@property (nonatomic, assign) EMOActionWalletEvent    event;

/** <#statements#>  */
@property (nonatomic, assign) EMOActionCharmEvent    charmEvent;

/** <#statements#>  */
@property (nonatomic, strong) EMOWalletDetailModel   * model;

@end

NS_ASSUME_NONNULL_END
