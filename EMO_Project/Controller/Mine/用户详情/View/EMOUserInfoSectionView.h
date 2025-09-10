//
//  EMOUserInfoSectionView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserInfoSectionView : UITableViewHeaderFooterView

/* title lab **/
@property (nonatomic, strong) UILabel   * titleLab;
/* <#statements#> **/
@property (nonatomic, strong) UIButton   * editBtn;

/* <#statements#> **/
@property (nonatomic, copy) void(^editActionBlock) (void);



@end

NS_ASSUME_NONNULL_END
