//
//  EMOGiftUserItemCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOGiftUserItemCell : UICollectionViewCell

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isSelectUser;

/** <#statements#>  */
@property (nonatomic, strong) EMOUserInfo   * userInfo;

@end

NS_ASSUME_NONNULL_END
