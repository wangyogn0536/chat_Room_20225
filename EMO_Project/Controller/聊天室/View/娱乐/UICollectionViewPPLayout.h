
//
//  UICollectionViewPPLayout.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/29.
//

#import <UIKit/UIKit.h>

@class UICollectionViewPPLayout;

@protocol  UICollectionViewPPLayoutDeleaget<NSObject>

@required
/**
 * 每个item的高度
 */
- (CGFloat)waterFallLayout:(UICollectionViewPPLayout *)waterFallLayout heightForItemAtIndexPath:(NSUInteger)indexPath itemWidth:(CGFloat)itemWidth;

@optional
/**
 * 有多少列
 */
- (NSUInteger)columnCountInWaterFallLayout:(UICollectionViewPPLayout *)waterFallLayout;

/**
 * 每列之间的间距
 */
- (CGFloat)columnMarginInWaterFallLayout:(UICollectionViewPPLayout *)waterFallLayout;

/**
 * 每行之间的间距
 */
- (CGFloat)rowMarginInWaterFallLayout:(UICollectionViewPPLayout *)waterFallLayout;

/**
 * 每个item的内边距
 */
- (UIEdgeInsets)edgeInsetdInWaterFallLayout:(UICollectionViewPPLayout *)waterFallLayout;

@end

@interface UICollectionViewPPLayout : UICollectionViewFlowLayout

@property (nonatomic, weak) id<UICollectionViewPPLayoutDeleaget> delegate;

@end
