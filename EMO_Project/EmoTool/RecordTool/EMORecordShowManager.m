//
//  EMORecordShowManager.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMORecordShowManager.h"
#import "EMORecordView.h"
#import "EMORecordToastContentView.h"

@interface EMORecordShowManager()
@property (nonatomic, strong) EMORecordView *voiceRecordView;
@property (nonatomic, strong) EMORecordTipView *tipView;
@end

@implementation EMORecordShowManager

- (void)updatePower:(float)power
{
    [self.voiceRecordView updatePower:power];
}


- (void)updateUIWithRecordState:(EMORecordState)state
{
    if (state == EMORecordState_Normal || state == EMORecordState_Cancel) {
        if (self.voiceRecordView.superview) {
            [self.voiceRecordView removeFromSuperview];
        }
        return;
    }
    
    if (state == EMORecordState_RecordTooShort) {
        
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (self.voiceRecordView.superview) {
                [self.voiceRecordView removeFromSuperview];
            }
        });
        
    }
    
    if (self.voiceRecordView.superview == nil) {
        [[UIApplication sharedApplication].keyWindow addSubview:self.voiceRecordView];
    }
    
    [self.voiceRecordView updateUIWithRecordState:state];
}

- (EMORecordView *)voiceRecordView
{
    if (_voiceRecordView == nil) {
        _voiceRecordView = [EMORecordView new];
        _voiceRecordView.frame = CGRectMake(0, 0, 150, 150);
        _voiceRecordView.center = CGPointMake([UIScreen mainScreen].bounds.size.width/2, [UIScreen mainScreen].bounds.size.height/2);
    }
    return _voiceRecordView;
}

@end
