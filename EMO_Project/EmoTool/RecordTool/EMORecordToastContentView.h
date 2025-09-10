//
//  EMORecordToastContentView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMORecordToastContentView : UIView

@end

//----------------------------------------//
@interface EMORecordingView : EMORecordToastContentView

- (void)updateWithPower:(float)power;

@end

//----------------------------------------//
@interface EMORecordReleaseToCancelView : EMORecordToastContentView


@end

//----------------------------------------//

@interface EMORecordCountingView : EMORecordToastContentView

- (void)updateWithRemainTime:(float)remainTime;

@end

//----------------------------------------//
@interface EMORecordTipView : EMORecordToastContentView

- (void)showWithMessage:(NSString *)msg;

@end

NS_ASSUME_NONNULL_END
