//
//  EMOImageAndVideoCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/20.
//

#import <UIKit/UIKit.h>


NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOImageAndVideoCellBlock)(NSIndexPath *path);

@interface EMOImageAndVideoCell : UICollectionViewCell

@property (strong, nonatomic)  UIImageView *imageV;

@property (strong, nonatomic)  UIButton *cancleBtn;

@property (strong, nonatomic)  UIImageView *playIcon;

@property(copy,nonatomic)EMOImageAndVideoCellBlock cancleBlock;

@property(nonatomic,strong)EMOBaseModel * model;

- (UIView *)snapshotView;

@end

NS_ASSUME_NONNULL_END
