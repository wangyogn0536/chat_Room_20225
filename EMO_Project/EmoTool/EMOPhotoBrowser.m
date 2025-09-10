//
//  EMOPhotoBrowser.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/2.
//

#import "EMOPhotoBrowser.h"

@implementation EMOPhotoBrowser

+ (void)photoBrowserWithPhotos:(NSArray *)photos currentIndex:(NSInteger)currentIndex{
    GKPhotoBrowser *browser = [GKPhotoBrowser photoBrowserWithPhotos:photos currentIndex:currentIndex];
    browser.showStyle = GKPhotoBrowserShowStyleZoom;        // 缩放显示
    browser.hideStyle = GKPhotoBrowserHideStyleZoomScale;   // 缩放隐藏
    browser.loadStyle = GKPhotoBrowserLoadStyleIndeterminateMask; // 不明确的加载方式带阴影
    browser.maxZoomScale = 20.0f;
    browser.doubleZoomScale = 2.0f;
    browser.failStyle = GKPhotoBrowserFailStyleCustom;
    [browser setupCoverViews:@[] layoutBlock:^(GKPhotoBrowser *photoBrowser, CGRect superFrame) {

        CGFloat pointY = 0;
        if (photoBrowser.isLandscape) {
            pointY = superFrame.size.height - 20;
        }else {
            pointY = superFrame.size.height - 10 - (KIsiPhoneX ? kSafeBottomSpace : 0);
        }
    }];
    
    [browser showFromVC:[EMOCommenMethods currentVC]];
}


@end
