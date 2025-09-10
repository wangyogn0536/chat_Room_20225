//
//  NSObject+EMONotifiEvent.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import <Foundation/Foundation.h>

#import <objc/runtime.h>
#import <objc/message.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSObject (EMONotifiEvent)


- (void)EMOAddNotifiCationEvent;
 
- (void)EMORemoveNotificationEvent;

- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param;


@end

NS_ASSUME_NONNULL_END
