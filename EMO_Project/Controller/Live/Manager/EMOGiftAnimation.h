//
//  EMOGiftAnimation.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/29.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOGiftAnimation : NSObject

+ (UIImageView*)animationGiftWithFromRect:(CGRect)from startPoint:(CGPoint)startPoint toRect:(CGRect)to giftBean:(EMOGiftModel *)gift micUser:(EMOUserInfo *)user superView:(nonnull UIView *)aView;

@end

NS_ASSUME_NONNULL_END
