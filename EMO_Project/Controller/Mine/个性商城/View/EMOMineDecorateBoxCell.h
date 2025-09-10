//
//  EMOMineDecorateBoxCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOMineDecorateBoxCell : UICollectionViewCell

@property (nonatomic, strong) EMODecorateModel  *dataModel;

@property (nonatomic, assign) BOOL    selectIndex;

@end

NS_ASSUME_NONNULL_END
