//
//  EMONobleBuyView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN


typedef void(^EMONobleBuyViewBlock)(void);

@interface EMONobleBuyView : EMOSheetAnimationView

@property(nonatomic,copy)EMONobleBuyViewBlock buyActionBlock;
@property(nonatomic,copy)EMONobleBuyViewBlock reracherBlock;

- (instancetype)initWithFrame:(CGRect)frame goodsModel:(EMONobleModel *)model;


@end

NS_ASSUME_NONNULL_END
