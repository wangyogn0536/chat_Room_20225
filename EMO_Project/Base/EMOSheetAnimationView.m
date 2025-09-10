//
//  EMOSheetAnimationView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import "EMOSheetAnimationView.h"

@interface EMOSheetAnimationView ()

@property (nonatomic,assign) BOOL isShow;

@end

@implementation EMOSheetAnimationView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.mainView = [[UIView alloc] init];
        [self addSubview:self.mainView];
        
        
    }
    return self;
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{

    for (UITouch * touch in touches) {

        if (touch.view != self) {
            return;
        }
    }

    if (self.touchNoRespod) {
        return;
    }

    if (self.isLeft) {
        [self closeLeftView];
    }else {
        [self closeView];
    }

}

- (void)closeView
{
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset((self.mainView.getHeight - self.hiddenHeight));
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) {
        self.hidden = YES;
        self.isShow = NO;
    }];
}



- (void)startAnimation
{
    self.hidden = NO;
    self.isShow = YES;
    
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}


- (void)startLeftAnimation {
    self.hidden = NO;
    self.isShow = YES;
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.mas_left).offset(0);
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) {
        
    }];
}

- (void)closeLeftView {
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.mas_left).offset(KSCREEN_W);
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) {
        self.hidden = YES;
    }];
}

@end
