//
//  EMOGiftsChildView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGiftsChildView : EMOBaseView<JXCategoryListContentViewDelegate>

/** 礼物类型  */
@property (nonatomic, assign) EMORoomGiftType    giftType;

/** 背包总价值  */
@property (nonatomic, copy) void(^boxTotlaPriceBlock) (NSInteger price);

- (void)refreshBoxGifts:(void(^)(NSInteger index))successBlock;

@end

NS_ASSUME_NONNULL_END
