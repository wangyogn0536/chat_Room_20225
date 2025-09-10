//
//  EMOProphesyInfoModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/17.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOProphesyInfoModel : EMOBaseModel

/** 最小压入  */
@property (nonatomic, assign) NSInteger    min_num;
/** 最大压入  */
@property (nonatomic, assign) NSInteger    max_num;
/** /手续费  */
@property (nonatomic, assign) NSInteger    fee;
/** 规则  */
@property (nonatomic, copy) NSString   * rule;
/** 总状态  0活动未开启  */
@property (nonatomic, assign) NSInteger    status;
/** <#statements#>  */
@property (nonatomic, copy) NSDictionary   * type_img;
/** 当前用户剩余金币  */
@property (nonatomic, assign) NSInteger    coin;

@end

NS_ASSUME_NONNULL_END
