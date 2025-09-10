//
//  EMORecordShowManager.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMORecordShowManager : NSObject

- (void)updateUIWithRecordState:(EMORecordState)state;

- (void)updatePower:(float)power;


@end

NS_ASSUME_NONNULL_END
