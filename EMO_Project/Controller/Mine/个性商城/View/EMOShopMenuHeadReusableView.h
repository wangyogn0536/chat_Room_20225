//
//  EMOShopMenuHeadReusableView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/4.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOShopMenuHeadReusableViewBlock)(NSInteger index);

@interface EMOShopMenuHeadReusableView : UICollectionReusableView

@property (nonatomic, copy) NSArray   * listArr;

@property (nonatomic, copy) EMOShopMenuHeadReusableViewBlock  selectActionBlock;

@end

NS_ASSUME_NONNULL_END
