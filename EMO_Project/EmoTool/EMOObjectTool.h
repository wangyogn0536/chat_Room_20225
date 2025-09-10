//
//  EMOObjectTool.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOObjectTool : NSObject

+ (void)EMOPostNotificationClass:(Class)className event:(NSInteger)event param:(nullable NSDictionary *)param;

@end

NS_ASSUME_NONNULL_END
