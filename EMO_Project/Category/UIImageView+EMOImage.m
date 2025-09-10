//
//  UIImageView+EMOImage.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "UIImageView+EMOImage.h"
#import "UIImageView+AFNetworking.h"

@implementation UIImageView (EMOImage)


- (void)emo_AFImage:(NSString *)urlStr placehoderImage:(NSString *)placeholder{
    
    UIImage * placeholderImage;
    if (placeholder.length < 1) {
        placeholder = DEFAULT_USERHEAD;
    }
    placeholderImage = [UIImage imageNamed:placeholder];
    
    if (urlStr.length < 1) {
        self.image = placeholderImage;
        return;
    }
    NSString * tempStr =[urlStr stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];

    [self sd_setImageWithURL:URL([tempStr stringByAdding]) placeholderImage:placeholderImage options:SDWebImageAllowInvalidSSLCertificates];
        
}

- (void)emo_AFImage:(NSString *)urlStr placehoderImage:(NSString *)placeholder completed:(void (^)(UIImage * _Nonnull image, NSURL * _Nonnull url, BOOL isResult))completedBlock{
    
    UIImage * placeholderImage;
    if (placeholder.length < 1) {
        placeholder = EMO_Defult_Place;
    }
    placeholderImage = [UIImage imageNamed:placeholder];
    
    if (urlStr.length < 1) {
        self.image = placeholderImage;
        if (completedBlock) {
            completedBlock(placeholderImage,[NSURL URLWithString:@""], NO);
        }
        return;
    }
    
    NSURLRequest *requestUrl = [NSURLRequest requestWithURL:URL([urlStr stringByAdding])];

    [self setImageWithURLRequest:requestUrl placeholderImage:placeholderImage success:^(NSURLRequest * _Nonnull request, NSHTTPURLResponse * _Nullable response, UIImage * _Nonnull image) {
        if (completedBlock) {
            completedBlock(image,request.URL, YES);
        }
        } failure:^(NSURLRequest * _Nonnull request, NSHTTPURLResponse * _Nullable response, NSError * _Nonnull error) {
            if (completedBlock) {
                completedBlock(placeholderImage,request.URL, NO);
            }
    }];
    
}

- (void)emo_AFImage:(NSString *)urlStr placehoderImage:(NSString *)placeholder pixelW:(CGFloat)w pixelH:(CGFloat)h{
    UIImage * placeholderImage;
    if (placeholder.length < 1) {
        placeholder = EMO_Defult_Place;
    }
    placeholderImage = [UIImage imageNamed:placeholder];
    
    if (urlStr.length < 1) {
        self.image = placeholderImage;
        return;
    }
    urlStr = FORMAT(@"%@?x-oss-process=image/resize,m_fill,h_%.0f,w_%.0f",urlStr,h,w);
    [self sd_setImageWithURL:URL([urlStr stringByAdding]) placeholderImage:placeholderImage];
}

- (void)EMO_startAnimation:(CGFloat)duration images:(NSMutableArray *)images count:(NSInteger)count{
    [self setAnimationImages:images];
    [self setAnimationDuration:duration];
    [self setAnimationRepeatCount:count];
    [self startAnimating];
}

- (void)EMO_stopAnimation{
    [self stopAnimating];
}


@end
