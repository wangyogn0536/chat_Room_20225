//
//  UIButton+EMOButton.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIButton (EMOButton)

+ (UIButton  *)creatNormalButton:(UIColor *)titleColor
                     contentAlig:(UIControlContentHorizontalAlignment)contentAlig
                            font:(UIFont *)titleFont
                           title:(NSString *)title;

- (void)EMO_AFButton:(NSString *)urlStr placehoderImage:(NSString *)placeholder;

@end

NS_ASSUME_NONNULL_END
