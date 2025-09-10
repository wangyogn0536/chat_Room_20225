//
//  UIImage+EMOImage.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface UIImage (EMOImage)

+ (UIImage *)imageWithColor:(UIColor *)color;

+ (UIImage *)imageWithColor:(UIColor *)color size:(CGSize)size;


- (UIImage *)scaleSize:(CGSize)newSize;

// 获取灰色图片
-(UIImage *)grayImage:(UIImage *)oldImage;

// 获取本地视频第一帧
+ (UIImage*)getLocationVideoPreViewImage:(NSURL *)path;

//只压不缩--按NSData大小压缩，返回NSData
- (NSData *)compressImageSizeToByte:(NSUInteger)maxLength;

// 获取本地图片文件
+ (UIImage *)imageNamed:(NSString *)name ofBundle:(NSString *)bundleName;
@end

NS_ASSUME_NONNULL_END
