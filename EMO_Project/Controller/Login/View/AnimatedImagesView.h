//
//  AnimatedImagesView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import <UIKit/UIKit.h>

#define kJSAnimatedImagesViewDefaultTimePerImage 10.0f

@protocol AnimatedImagesViewDelegate;

@interface AnimatedImagesView : UIView

@property (nonatomic, assign) id<AnimatedImagesViewDelegate> delegate;

@property (nonatomic, assign) NSTimeInterval timePerImage;

- (void)startAnimating;
- (void)stopAnimating;

- (void)reloadData;

@end

@protocol AnimatedImagesViewDelegate
- (NSUInteger)animatedImagesNumberOfImages:(AnimatedImagesView *)animatedImagesView;
- (UIImage *)animatedImagesView:(AnimatedImagesView *)animatedImagesView imageAtIndex:(NSUInteger)index;
@end
