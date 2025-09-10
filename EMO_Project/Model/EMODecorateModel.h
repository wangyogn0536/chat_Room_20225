//
//  EMODecorateModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMODecoratePriceModel;

@interface EMODecorateModel : EMOBaseModel

/** 装扮ID  */
@property (nonatomic, assign) NSInteger    dress_id;
/** 装扮名称  */
@property (nonatomic, copy) NSString   * name;
/** 静态图  */
@property (nonatomic, copy) NSString   * static_url;
/** 动画  */
@property (nonatomic, copy) NSString   * animation_url;
/** 获得说明  */
@property (nonatomic, copy) NSString   * get_readme;
//装饰品介绍
@property (nonatomic, copy) NSString   * msgContent;
//装扮获得渠道  0商城  1活动  2贵族
@property (nonatomic, assign) NSInteger    kind;

/** 当前装扮  1是  */
@property (nonatomic, assign) BOOL    is_use;
/** 到期时间  */
@property (nonatomic, copy) NSString    *end_time;


@property (nonatomic, strong) NSArray <EMODecoratePriceModel *> *price;

@end
@interface EMODecoratePriceModel : EMOBaseModel

/** 价格  */
@property (nonatomic, assign) NSInteger    price;
/** 时长 天  */
@property (nonatomic, assign) NSInteger    time;

@end

NS_ASSUME_NONNULL_END
