//
//  EMOUserLabelSelectCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserLabelSelectCell : UICollectionViewCell

/* <#statements#> **/
@property (nonatomic, copy) NSString   * titleStr;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    cid;

/** <#statements#>  */
@property (nonatomic, copy) void(^deleteActionBlock) (id myCell);

@end

NS_ASSUME_NONNULL_END
