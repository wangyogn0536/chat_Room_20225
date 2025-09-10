//
//  EMOAutoresizeLabelFlowCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOAutoresizeLabelFlowCell : UICollectionViewCell

- (void)configCellWithTitle:(NSString *)title;

@property (nonatomic,strong) UILabel *titleLabel;


@end

NS_ASSUME_NONNULL_END
