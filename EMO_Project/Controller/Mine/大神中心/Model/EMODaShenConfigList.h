//
//  EMODaShenConfigList.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMODaShenTaskingConfig;
@class EMODaShenDispathConfig;

@interface EMODaShenConfigList : EMOBaseModel

@property (nonatomic, copy) NSString   * notify;

@property (nonatomic, strong) EMODaShenTaskingConfig   * tasking;

@property (nonatomic, strong) EMODaShenDispathConfig   * dispatch;

@end

@interface EMODaShenTaskingConfig : EMOBaseModel

///总数
@property (nonatomic, copy) NSString   * skill_counts;
///开启的数量
@property (nonatomic, copy) NSString   * notify_counts;

@end

@interface EMODaShenDispathConfig : EMOBaseModel

///总数
@property (nonatomic, copy) NSString   * meet_card_counts;
///开启的数量
@property (nonatomic, copy) NSString   * notfiy_meet_count;

@end


NS_ASSUME_NONNULL_END
