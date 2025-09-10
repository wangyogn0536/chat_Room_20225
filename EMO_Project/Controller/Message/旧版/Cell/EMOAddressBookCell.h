//
//  EMOAddressBookCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOAddressBookCell : EMOBaseTableCell

@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UIButton *focuBtn;
@property (weak, nonatomic) IBOutlet UILabel *addressLab;
@property (weak, nonatomic) IBOutlet UIView *addressView;

@property (nonatomic, assign) NSInteger    type;

@end

NS_ASSUME_NONNULL_END
