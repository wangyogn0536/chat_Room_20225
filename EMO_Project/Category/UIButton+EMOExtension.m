//
//  UIButton+EMOExtension.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/8.
//

#import "UIButton+EMOExtension.h"

static void * touchBlockKey = &touchBlockKey;
static NSString *const IndicatorViewKey = @"indicatorView";
static NSString *const ButtonTextObjectKey = @"buttonTextObject";

@implementation UIButton (EMOExtension)

- (void)addTouchHandler:(TouchBlock)handler {
  objc_setAssociatedObject(self, touchBlockKey, handler, OBJC_ASSOCIATION_COPY_NONATOMIC);
  [self addTarget:self action:@selector(touchUpInSide:) forControlEvents:UIControlEventTouchUpInside];
}

-(void)touchUpInSide:(UIButton *)button {
  TouchBlock block = objc_getAssociatedObject(self, touchBlockKey);
  if (block) {
    block(button);
  }
}

#pragma mark - 显示菊花
- (void)showIndicator:(UIActivityIndicatorViewStyle)style {
  UIActivityIndicatorView *indicator = [[UIActivityIndicatorView alloc]initWithActivityIndicatorStyle:style];
  indicator.center = CGPointMake(self.bounds.size.width/2, self.bounds.size.height/2);
  [indicator startAnimating];
  
  NSString *currentButtonText = self.titleLabel.text;
  
  objc_setAssociatedObject(self, &ButtonTextObjectKey, currentButtonText, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  objc_setAssociatedObject(self, &IndicatorViewKey, indicator, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
  
  self.enabled = NO;
  [self setTitle:@"" forState:UIControlStateNormal];
  [self addSubview:indicator];
}

- (void)hideIndicator{
  NSString *currentBtnText = (NSString *)objc_getAssociatedObject(self, &ButtonTextObjectKey);
  UIActivityIndicatorView *indicator = (UIActivityIndicatorView *)objc_getAssociatedObject(self, &IndicatorViewKey);
  self.enabled = YES;
  [indicator stopAnimating];
  [indicator removeFromSuperview];
  [self setTitle:currentBtnText forState:UIControlStateNormal];
}

@end
