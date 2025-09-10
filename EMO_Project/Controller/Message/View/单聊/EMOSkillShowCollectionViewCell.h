//
//  EMOSkillShowCollectionViewCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOSkillShowCollectionViewCellBlock)(EMOSkillModel * model);

@interface EMOSkillShowCollectionViewCell : UICollectionViewCell

@property (nonatomic, strong) EMOSkillModel  *dataModel;

@property (nonatomic, assign) NSInteger  index;

@property(nonatomic,copy)EMOSkillShowCollectionViewCellBlock  orderActionBlock;

@end

NS_ASSUME_NONNULL_END
