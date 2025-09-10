//
//  EMOMovingLabelsView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/8.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOMovingLabelsView : UIView

@property (strong, nonatomic) UICollectionView *collection;
@property (nonatomic, assign) CGFloat colWidth;
@property (nonatomic, strong) NSArray <NSAttributedString *> *dataArray;

@property (nonatomic, assign) CGFloat minSpace;
@property (nonatomic, assign) CGFloat speed;

typedef void (^SomeDicBlock)(NSDictionary * info);
@property (nonatomic, copy) SomeDicBlock block;

- (void)startAnimation;
- (void)pauseAnimation;
- (void)stopAnimation;

@end

NS_ASSUME_NONNULL_END
