//
//  EMORoomGiftsItemCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/29.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class EMOGiftModel;

@interface EMORoomGiftsItemCell : UICollectionViewCell
@property (weak, nonatomic) IBOutlet UIImageView *giftView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UIView *view;

/** <#statements#>  */
@property (nonatomic, strong) EMOGiftModel   * model;

/** 礼物类型  */
@property (nonatomic, assign) EMORoomGiftType    giftType;

@end

NS_ASSUME_NONNULL_END
