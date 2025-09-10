//
//  EMOShopGoodListCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/5.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOShopGoodListCell : UICollectionViewCell

@property (nonatomic, strong) EMODecorateModel  *dataModel;

@property (nonatomic, assign) BOOL    selectIndex;

@end

NS_ASSUME_NONNULL_END
