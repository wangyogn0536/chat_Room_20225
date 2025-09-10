//
//  EMOGiftsView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOBaseView.h"
#import "EMORoomGiftsItemCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGiftsView : EMOBaseView

/** <#statements#>  */
@property (nonatomic, assign) EMORoomGiftType    giftType;

/** 选中礼物  */
@property (nonatomic, strong) EMOGiftModel   * selectModel;

@property (nonatomic, strong) NSMutableArray   * boxArr;

@property (nonatomic, assign) NSInteger   totlaPrice;


/** <#statements#>  */
@property (nonatomic, copy) void(^changeItemBlock) (EMORoomGiftType    giftType);

/** 背包总价值  */
@property (nonatomic, copy) void(^boxTotlaPriceBlock) (NSInteger price);

/** 选中背包礼物  */
@property (nonatomic, copy) void(^chooseBoxGiftBlock) (EMOGiftModel   * selectModel);

/** <#statements#>  */
@property (nonatomic, copy) void(^allGiftSendBlock) (void);

@property (nonatomic, copy) void(^cleanGiftSendBlock) (NSMutableArray   * boxArr, NSInteger totlaPrice);

// 刷新背包礼物
- (void)refreshBoxGifts:(void(^)(NSInteger index))successBlock;

@end

NS_ASSUME_NONNULL_END
