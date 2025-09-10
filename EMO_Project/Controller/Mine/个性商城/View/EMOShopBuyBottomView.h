//
//  EMOShopBuyBottomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOShopBuyBottomViewBlock)(NSInteger selectType);

typedef void(^EMOShopBuyBottomViewUserBlock)(NSString * titleStr,NSInteger selectType);

@interface EMOShopBuyBottomView : UIView

@property(nonatomic,copy)EMOShopBuyBottomViewBlock chooseActionBlock;

@property(nonatomic,copy)EMOShopBuyBottomViewUserBlock boxUserActionBlock;

-(void)setChooseAction:(EMODecorateModel *)model;

- (instancetype)initType:(BOOL)isBox;


@end

NS_ASSUME_NONNULL_END
