//
//  EMOUserSKillCollectionCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/9/6.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOUserSKillCollectionCellBlock)(EMOSkillModel * model);

@interface EMOUserSKillCollectionCell : UICollectionViewCell

@property (nonatomic, strong) EMOSkillModel  *dataModel;

@property (nonatomic, assign) NSInteger  index;

@property(nonatomic,copy)EMOUserSKillCollectionCellBlock  orderActionBlock;

@end

NS_ASSUME_NONNULL_END
