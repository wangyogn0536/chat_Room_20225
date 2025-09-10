//
//  EMOCreatRoomFloatingView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOCreatRoomFloatingView.h"

@implementation EMOCreatRoomFloatingView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"捡起纸星")];
        imgView.contentMode=UIViewContentModeScaleAspectFit;
        [self addSubview:imgView];
        imgView.userInteractionEnabled = YES;
        
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.mas_equalTo(UIEdgeInsetsMake(0, 0, 0, 0));
        }];
        
        
        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(touchMove:)];
         [self addGestureRecognizer:pan];
    }
    return self;
}

#pragma mark pan   平移手势事件
-(void)touchMove:(UIPanGestureRecognizer *)sender{
    CGPoint point = [sender translationInView:EMOCommenMethods.currentVC.view];
    CGFloat x = self.center.x + point.x;
    CGFloat y = self.center.y + point.y;
    self.center = CGPointMake(x, y);
    [sender setTranslation:CGPointMake(0, 0) inView:EMOCommenMethods.currentVC.view];
    
    if (sender.state == UIGestureRecognizerStateEnded){
        
        CGFloat x = self.frame.origin.x;
        CGFloat y = self.frame.origin.y;
        
        if (x<=(KSCREEN_W/2-33)) {
            x = 0;
        }else if (x>(KSCREEN_W/2-33)){
            x = KSCREEN_W-69;
        }
        if (y<0)
        {
            y=0;
        }else if (y>KSCREEN_H-kTabBarHeight-kNavHeight - 69){
            y = KSCREEN_H-kTabBarHeight-kNavHeight - 69;
        }
        
        [UIView animateWithDuration:0.3 animations:^{
            self.frame = FRAME(x, y, 69, 69);
        } completion:^(BOOL finished) {
            self.frame = FRAME(x, y, 69, 69);
        }];
    }
}


@end
