//
//  NSMutableAttributedString+EMOAttributed.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSMutableAttributedString (EMOAttributed)


- (NSMutableAttributedString *)EMOAppendString:(NSString*)string font:(UIFont *)font color:(UIColor *)color;

- (NSMutableAttributedString *)EMOAppendView:(UIView *)view size:(CGSize)size;

- (NSMutableAttributedString *)EMOAppendView:(UIView *)view size:(CGSize)size contentMode:(UIViewContentMode)contentMode;


@end

NS_ASSUME_NONNULL_END
