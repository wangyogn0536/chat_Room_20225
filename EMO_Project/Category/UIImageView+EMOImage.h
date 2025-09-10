//
//  UIImageView+EMOImage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIImageView (EMOImage)

- (void)emo_AFImage:(NSString *)urlStr placehoderImage:(NSString *)placeholder;

- (void)emo_AFImage:(NSString *)urlStr placehoderImage:(NSString *)placeholder completed:(void (^)(UIImage * _Nonnull image, NSURL * _Nonnull url, BOOL isResult))completedBlock;

- (void)emo_AFImage:(NSString *)urlStr placehoderImage:(NSString *)placeholder pixelW:(CGFloat)w pixelH:(CGFloat)h;

- (void)EMO_startAnimation:(CGFloat)duration images:(NSMutableArray *)images count:(NSInteger)count;

- (void)EMO_stopAnimation;

@end

NS_ASSUME_NONNULL_END
