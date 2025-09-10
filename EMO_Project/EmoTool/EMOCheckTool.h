//
//  EMOCheckTool.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOCheckTool : NSObject

+ (instancetype)shareInstance;


+ (BOOL)iPhoneDeviceVersion:(CGFloat)version;

/*! @brief *
 *  是否允许推送
 */
+ (BOOL)isAllowedNotification;

/*! @brief *
 检查一个对象是否为空
 */
+ (BOOL)isNullObject:(id)anObject;
/*! @brief *
 *  检查一个valueObj,keyObj对象是否有一个是空的
 */
+ (BOOL)checkValue:(id)value key:(id)key;
/*! @brief *
 *  检查一个数组是否是空的
 */
+ (BOOL)arrayIsNull:(NSArray *)array;

/*! @brief *
 *  检查一个字典是否是空的
 */
+ (BOOL)dictIsNull:(NSDictionary *)dict;

/*! @brief *
 *  是否有麦克风使用权限
 *
 *  @param authorized 有权限回调
 *  @param restricted 无权限回调
 */
+(void)soundAuthorizationStatusAuthorized:(void(^)(void))authorized restricted:(void(^)(void))restricted;

@end

NS_ASSUME_NONNULL_END
