//
//  EMOUserLabelItemCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserLabelItemCell : UICollectionViewCell

/* <#statements#> **/
@property (nonatomic, copy) NSString   * titleStr;
/** <#statements#>  */
@property (nonatomic, assign) BOOL    isCard;


- (void)listModel:(BOOL)isSelect cid:(NSInteger)cid;


@end

NS_ASSUME_NONNULL_END
