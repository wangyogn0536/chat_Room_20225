//
//  EMOAutoresizeLabelFlowLayout.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol EMOAutoresizeLabelFlowLayoutDelegate <NSObject>

@optional

- (void)layoutFinishWithNumberOfline:(NSInteger)number;

@end

@protocol EMOAutoresizeLabelFlowLayoutDataSource <NSObject>

- (NSString *)titleForLabelAtIndexPath:(NSIndexPath *)indexPath;

@end

@interface EMOAutoresizeLabelFlowLayout : UICollectionViewFlowLayout

@property (nonatomic,weak) id <EMOAutoresizeLabelFlowLayoutDataSource> dataSource;
@property (nonatomic,weak) id <EMOAutoresizeLabelFlowLayoutDelegate> delegate;

@end

NS_ASSUME_NONNULL_END
