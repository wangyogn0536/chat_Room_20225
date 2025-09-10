//
//  EMORecordButton.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@class EMORecordButton;

typedef void (^RecordTouchDown)         (EMORecordButton *recordButton);
typedef void (^RecordTouchUpOutside)    (EMORecordButton *recordButton);
typedef void (^RecordTouchUpInside)     (EMORecordButton *recordButton);
typedef void (^RecordTouchDragEnter)    (EMORecordButton *recordButton);
typedef void (^RecordTouchDragInside)   (EMORecordButton *recordButton);
typedef void (^RecordTouchDragOutside)  (EMORecordButton *recordButton);
typedef void (^RecordTouchDragExit)     (EMORecordButton *recordButton);


@interface EMORecordButton : UIButton



@property (nonatomic, copy) RecordTouchDown         recordTouchDownAction;
@property (nonatomic, copy) RecordTouchUpOutside    recordTouchUpOutsideAction;
@property (nonatomic, copy) RecordTouchUpInside     recordTouchUpInsideAction;
@property (nonatomic, copy) RecordTouchDragEnter    recordTouchDragEnterAction;
@property (nonatomic, copy) RecordTouchDragInside   recordTouchDragInsideAction;
@property (nonatomic, copy) RecordTouchDragOutside  recordTouchDragOutsideAction;
@property (nonatomic, copy) RecordTouchDragExit     recordTouchDragExitAction;

- (void)setButtonStateWithRecording;
- (void)setButtonStateWithNormal;

@end

NS_ASSUME_NONNULL_END
