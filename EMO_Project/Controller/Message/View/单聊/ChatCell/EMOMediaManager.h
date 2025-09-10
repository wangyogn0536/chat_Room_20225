//
//  EMOMediaManager.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/9.
//

#import <Foundation/Foundation.h>


typedef void (^EMODownsizeImageBlock)(UIImage *_Nullable image, BOOL doNothing);

NS_ASSUME_NONNULL_BEGIN

@interface EMOMediaManager : NSObject
+ (EMOMediaManager *)sharedManager;

@property (nonatomic, copy) EMODownsizeImageBlock progressBlock;

- (void)downsizeImage:(UIImage *)image
      completionBlock:(EMODownsizeImageBlock)imageBlock
        progressBlock:(EMODownsizeImageBlock)progressBlock;

/**
 降低图片分辨率，同步方法

 @param image 原始图片
 @return 压缩过的图片
 */
- (UIImage *)downsizeImage:(UIImage *)image;


- (UIImage *)fixOrientation:(UIImage *)image;
@end

NS_ASSUME_NONNULL_END
