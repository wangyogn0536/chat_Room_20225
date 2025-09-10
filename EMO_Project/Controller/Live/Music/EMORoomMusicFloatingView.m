//
//  EMORoomMusicFloatingView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMORoomMusicFloatingView.h"

@implementation EMORoomMusicFloatingView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_room_btn_29")];
        [self addSubview:imgView];
        imgView.userInteractionEnabled = YES;
        
        UIButton *button = [UIButton buttonWithImage:@"EMO_delete_img"];
        [button addTarget:self action:@selector(closeMusicAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:button];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(44, 44));
            make.left.mas_equalTo(5);
            make.bottom.mas_equalTo(-5);
        }];
        
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(20, 20));
            make.top.mas_equalTo(5);
            make.right.mas_equalTo(-5);
        }];
        
        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(touchMove:)];
         [self addGestureRecognizer:pan];
        
        [self addTarget:self action:@selector(musicAction)];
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
            x = KSCREEN_W-60;
        }
        
        if (y<=kNavHeight) {
            y = kNavHeight;
        }else if (y>KSCREEN_H-kTabBarHeight - 70){
            y = KSCREEN_H-kTabBarHeight - 70;
        }
        
        [UIView animateWithDuration:0.3 animations:^{
            self.frame = FRAME(x, y, 60, 64);
        } completion:^(BOOL finished) {
            self.frame = FRAME(x, y, 60, 64);
        }];
    }
}

- (void)musicAction{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomMusicView, @{@"view":self});
    
}

- (void)closeMusicAction{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomCloseMusic, @{@"view":self});
    
}

@end
