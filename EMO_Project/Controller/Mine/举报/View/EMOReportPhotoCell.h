//
//  EMOReportPhotoCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/9.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOReportPhotoCell : UICollectionViewCell

@property (weak, nonatomic) IBOutlet UIButton *deleteBtn;
@property (weak, nonatomic) IBOutlet UIImageView *imgView;

/** <#statements#>  */
@property (nonatomic, copy) void(^deleteButtonAction) (id view);

@end

NS_ASSUME_NONNULL_END
