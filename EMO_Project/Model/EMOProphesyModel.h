//
//  EMOProphesyModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/17.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOProphesyModel : EMOBaseModel

/** 当前预言得状态 0押注中  1开奖中 2已开奖  */
@property (nonatomic, assign) NSInteger    status;
/** 平局压入数量  */
@property (nonatomic, assign) NSInteger    flat_num;
/** 平局压入人数  */
@property (nonatomic, assign) NSInteger    flat_count;
/** 蓝色压入数量  */
@property (nonatomic, assign) NSInteger    blue_num;
/** 蓝色压入人数  */
@property (nonatomic, assign) NSInteger    blue_count;
/** 红色压入数量  */
@property (nonatomic, assign) NSInteger    red_num;
/** 红色压入人数  */
@property (nonatomic, assign) NSInteger    red_count;
/** 当前期号  */
@property (nonatomic, assign) NSInteger    stage;
/** 时间  倒计时  */
@property (nonatomic, assign) NSInteger    time;

/** 0平局 1蓝方胜 2红方胜  */
@property (nonatomic, assign) NSInteger    win_type;

/** 0 石头 1剪刀 2 布  */
@property (nonatomic, assign) NSInteger    blue_type;
/** 0 石头 1剪刀 2 布  */
@property (nonatomic, assign) NSInteger    red_type;

/** 获得收益  */
@property (nonatomic, assign) CGFloat    num;

@end

NS_ASSUME_NONNULL_END
