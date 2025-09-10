//
//  EMOBaseTableCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol EMOBaseCellDelegate <NSObject>

@optional

- (void)_tableviewSelect:(id)view index:(NSInteger)index;

@end

@interface EMOBaseTableCell : UITableViewCell

@property (nonatomic, weak) id<EMOBaseCellDelegate> delegate;

@property (nonatomic, strong) NSIndexPath  *indexPath;

@property (nonatomic, strong) EMOBaseModel  *dataModel;

- (void)cellDataObj:(EMOBaseModel *)model;

@end

NS_ASSUME_NONNULL_END
