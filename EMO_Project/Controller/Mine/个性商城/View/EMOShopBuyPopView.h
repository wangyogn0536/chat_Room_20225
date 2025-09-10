//
//  EMOShopBuyPopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN
typedef void(^EMOShopBuyPopViewBlock)(EMODecoratePriceModel * selectM);

typedef void(^EMOShopBuyPopViewReracherBlock)(void);

@interface EMOShopBuyPopView : EMOSheetAnimationView

@property(nonatomic,copy)EMOShopBuyPopViewReracherBlock reracherBlock;

@property(nonatomic,copy)EMOShopBuyPopViewBlock buyActionBlock;

//装饰品介绍
@property (nonatomic, strong) NSString   * contentStr;

- (instancetype)initWithFrame:(CGRect)frame goodsModel:(EMODecorateModel *)goodsModel;

@end

NS_ASSUME_NONNULL_END
