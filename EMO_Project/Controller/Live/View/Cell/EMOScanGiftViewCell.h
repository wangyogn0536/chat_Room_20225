//
//  EMOScanGiftViewCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOScanGiftViewCell : UICollectionViewCell

/** <#statements#>  */
@property (nonatomic, strong) EMOGiftModel   * model;

@property (weak, nonatomic) IBOutlet UILabel *titleLab;

/** <#statements#>  */
@property (nonatomic, copy) NSDictionary   * dict;

@end

NS_ASSUME_NONNULL_END
