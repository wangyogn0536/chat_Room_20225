//
//  EMOUserEditPhotoCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/24.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserEditPhotoCell : UICollectionViewCell

@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UIButton *deleteBtn;

/** <#statements#>  */
@property (nonatomic, copy) void(^deleteCallBack) (EMOUserEditPhotoCell *deleteCell);

@end

NS_ASSUME_NONNULL_END
