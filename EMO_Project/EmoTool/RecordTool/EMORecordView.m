//
//  EMORecordView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMORecordView.h"

@interface EMORecordView ()
@property (nonatomic, strong) EMORecordingView *recodingView;
@property (nonatomic, strong) EMORecordReleaseToCancelView *releaseToCancelView;
@property (nonatomic, strong) EMORecordCountingView *countingView;
@property (nonatomic, assign) EMORecordState currentState;
@property (nonatomic, strong) EMORecordTipView *tipView;

@end

@implementation EMORecordView

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self = [super initWithFrame:frame])
    {
        [self setUp];
    }
    return self;
}

- (void)setUp
{
    self.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.6];

    self.recodingView = [[EMORecordingView alloc] init];
    [self addSubview:self.recodingView];
    self.recodingView.hidden = YES;

    self.releaseToCancelView = [[EMORecordReleaseToCancelView alloc] init];
    [self addSubview:self.releaseToCancelView];
    self.releaseToCancelView.hidden = YES;
    
    self.countingView = [[EMORecordCountingView alloc] init];
    [self addSubview:self.countingView];
    self.countingView.hidden = YES;

    self.tipView = [[EMORecordTipView alloc] initWithFrame:FRAME(0, 0, 150, 150)];
    [self addSubview:self.tipView];
    self.tipView.hidden = YES;
}

- (void)layoutSubviews
{
    [super layoutSubviews];
    self.layer.cornerRadius = 6;
    self.clipsToBounds = YES;
    self.recodingView.frame = self.bounds;
    self.releaseToCancelView.frame = self.bounds;
    self.countingView.frame = self.bounds;
}

- (void)updatePower:(float)power
{
    if (self.currentState != EMORecordState_Recording) {
        return;
    }
    [self.recodingView updateWithPower:power];
}

- (void)updateWithRemainTime:(float)remainTime
{
    if (self.currentState != EMORecordState_RecordCounting || self.releaseToCancelView.hidden == false) {
        return;
    }
    [self.countingView updateWithRemainTime:remainTime];
}


- (void)updateUIWithRecordState:(EMORecordState)state
{
    self.currentState = state;
    if (state == EMORecordState_Normal) {
        self.recodingView.hidden = YES;
        self.releaseToCancelView.hidden = YES;
        self.countingView.hidden = YES;
        self.tipView.hidden = YES;
    }
    else if (state == EMORecordState_Recording)
    {
        self.recodingView.hidden = NO;
        self.releaseToCancelView.hidden = YES;
        self.countingView.hidden = YES;
        self.tipView.hidden = YES;
    }
    else if (state == EMORecordState_ReleaseToCancel)
    {
        self.recodingView.hidden = YES;
        self.releaseToCancelView.hidden = NO;
        self.countingView.hidden = YES;
        self.tipView.hidden = YES;
    }
    else if (state == EMORecordState_RecordCounting)
    {
        self.recodingView.hidden = YES;
        self.releaseToCancelView.hidden = YES;
        self.countingView.hidden = NO;
        self.tipView.hidden = YES;
    }
    else if (state == EMORecordState_RecordTooShort)
    {
        self.recodingView.hidden = YES;
        self.releaseToCancelView.hidden = YES;
        self.countingView.hidden = YES;
        self.tipView.hidden = NO;
        
        [self.tipView showWithMessage:@"录音时间太短"];
    }
}
@end
