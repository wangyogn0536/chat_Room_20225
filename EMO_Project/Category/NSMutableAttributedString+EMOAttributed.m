//
//  NSMutableAttributedString+EMOAttributed.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "NSMutableAttributedString+EMOAttributed.h"


@implementation NSMutableAttributedString (EMOAttributed)


- (NSMutableAttributedString *)EMOAppendString:(NSString *)string font:(UIFont *)font color:(UIColor *)color
{
    NSMutableAttributedString *attachment = [[NSMutableAttributedString alloc] initWithString:string];
    attachment.font = font;
    attachment.color = color;
    [self appendAttributedString:attachment];
    return self;
}


- (NSMutableAttributedString *)EMOAppendView:(UIView *)view size:(CGSize)size
{
    return [self EMOAppendView:view size:size contentMode:UIViewContentModeCenter];
}


- (NSMutableAttributedString *)EMOAppendView:(UIView *)view size:(CGSize)size contentMode:(UIViewContentMode)contentMode
{
    
    NSMutableAttributedString *attachment = [NSMutableAttributedString attachmentStringWithContent:view contentMode:contentMode attachmentSize:size alignToFont:self.font alignment:YYTextVerticalAlignmentCenter];
    [self appendAttributedString: attachment];
    
    return self;
}



@end
