//
//  EMOeffects.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOeffects : NSObject

//特效名称
@property (nullable, nonatomic, copy) NSString *effectName;
//特效资源地址
@property (nullable, nonatomic, copy) NSString *filePath;
//特效资源id
@property (nonatomic, assign) NSInteger soundId;

@end

NS_ASSUME_NONNULL_END
