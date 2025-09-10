//
//  EMORoomBubblesView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMORoomBubblesView.h"

@interface EMORoomBubblesView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * avatarView;

@end

@implementation EMORoomBubblesView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_room_img_33")];
        [self addSubview:imgView];
        imgView.userInteractionEnabled = YES;
        
        UIButton *button = [UIButton buttonWithImage:@"EMO_room_img_34"];
        [self addSubview:button];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(65, 65));
            make.center.mas_equalTo(self);
        }];
        
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(30, 30));
            make.top.mas_equalTo(0);
            make.right.mas_equalTo(0);
        }];
        
        _closeBtn = button;
        
        _avatarView = [[UIImageView alloc]init];
        _avatarView.yy_radius = 24;
        _avatarView.backgroundColor = UIColor.grayColor;
        [self addSubview:_avatarView];
        
        [_avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(48, 48));
            make.center.mas_equalTo(imgView);
        }];
        
        
        UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:self action:@selector(touchMove:)];
         [self addGestureRecognizer:pan];
        
        [self addTarget:self action:@selector(openLiveAction)];
        
        self.frame = FRAME(KSCREEN_W-95, KSCREEN_H-kTabBottomHeight - 180 , 85, 85);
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
            x = 10;
        }else if (x>(KSCREEN_W/2-33)){
            x = KSCREEN_W-95;
        }
        
        if (y<=kNavHeight) {
            y = kNavHeight;
        }else if (y>KSCREEN_H-kTabBarHeight - 70){
            y = KSCREEN_H-kTabBarHeight - 85;
        }
        
        [UIView animateWithDuration:0.3 animations:^{
            self.frame = FRAME(x, y, 85, 85);
        } completion:^(BOOL finished) {
            self.frame = FRAME(x, y, 85, 85);
        }];
    }
}

- (void)openLiveAction{
    
    
}

@end
