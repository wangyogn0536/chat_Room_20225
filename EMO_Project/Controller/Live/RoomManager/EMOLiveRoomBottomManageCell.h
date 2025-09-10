//
//  EMOLiveRoomBottomManageCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomBottomManageCell : UICollectionViewCell

@property(nonatomic,strong)NSString * contentStr;

-(void)setTagHidden:(BOOL)isHidden;

@end

NS_ASSUME_NONNULL_END
