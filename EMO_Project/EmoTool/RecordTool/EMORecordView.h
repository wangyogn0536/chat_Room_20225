//
//  EMORecordView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import <UIKit/UIKit.h>
#import "EMORecordToastContentView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORecordView : UIView

- (void)updateUIWithRecordState:(EMORecordState)state;

- (void)updatePower:(float)power;

@end

NS_ASSUME_NONNULL_END
