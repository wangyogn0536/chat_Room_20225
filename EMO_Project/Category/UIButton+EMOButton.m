//
//  UIButton+EMOButton.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "UIButton+EMOButton.h"
#import "UIButton+AFNetworking.h"

@implementation UIButton (EMOButton)

+ (UIButton  *)creatNormalButton:(UIColor *)titleColor contentAlig:(UIControlContentHorizontalAlignment)contentAlig font:(UIFont *)titleFont title:(NSString *)title
{
    UIButton *btn = [UIButton buttonWithType:UIButtonTypeCustom];
    if (titleColor != nil) {
        [btn setTitleColor:titleColor forState:UIControlStateNormal];
    }
    btn.contentHorizontalAlignment = contentAlig;
    if (title != nil) {
        [btn setTitle:title forState:UIControlStateNormal];
    }
    if (titleFont != nil) {
        btn.titleLabel.font = titleFont;
    }
    return btn;
}

- (void)EMO_AFButton:(NSString *)urlStr placehoderImage:(NSString *)placeholder{
    
    UIImage * placeholderImage;
    if (placeholder.length < 1) {
        placeholder = EMO_Defult_Place;
    }
    placeholderImage = [UIImage imageNamed:placeholder];
    
    if (urlStr.length < 1) {
        [self setImage:placeholderImage forState:0];
        return;
    }

    NSURL *URL = [NSURL URLWithString:[urlStr stringByAdding]];
    [self setBackgroundImageForState:0 withURL:URL placeholderImage:placeholderImage];
}

@end
