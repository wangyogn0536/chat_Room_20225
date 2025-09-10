//
//  EMOUserLevelModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserLevelModel : EMOBaseModel

/** id  */
@property (nonatomic, assign) NSInteger    leverId;

/** 用户经验值  */
@property (nonatomic, assign) NSInteger    user_exp;

/** 等级标识  */
@property (nonatomic, copy) NSString   * icon_url;
/** 等级  */
@property (nonatomic, copy) NSString   * level;

/** 下一等级  */
@property (nonatomic, strong) EMOUserLevelModel   * next_level;


/** 等级昵称  */
@property (nonatomic, copy) NSString   * name;
///等级经验
@property (nonatomic, copy) NSString   * exp;
///下一等级经验值
@property (nonatomic, copy) NSString   * exp_step;
//等级
@property (nonatomic, copy) NSString   * level_num;
//等级集合
@property (nonatomic, strong) NSMutableArray   * level_num_exp;


/** 等级勋章  */
@property (nonatomic, copy) NSString   * medal_url;
/** 下一等级经验值  */
@property (nonatomic, assign) NSInteger    next_exp;
/** 1满级 0未满级  */
@property (nonatomic, assign) BOOL    mz;


@end

NS_ASSUME_NONNULL_END
