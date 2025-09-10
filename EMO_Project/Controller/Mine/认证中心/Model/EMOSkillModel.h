//
//  EMOSkillModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/14.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSkillModel : EMOBaseModel
///技能id
@property (nonatomic, copy) NSString   * skillId;
///技能名称
@property (nonatomic, copy) NSString   * name;
///技能url
@property (nonatomic, copy) NSString   * skill_url;

@property (nonatomic, strong) NSArray<EMOSkillModel *> *childrens;


@property (nonatomic, copy) NSString   * user_id;
///审核类型 1. 认证技能 2.修改资料
@property (nonatomic, copy) NSString   * cert_type;
///技能id
@property (nonatomic, copy) NSString   * skill_id;
//技能类型id    
@property (nonatomic, copy) NSString   * skill_category_id;
@property (nonatomic, copy) NSString   * voice_id;
///音色地址
@property (nonatomic, copy) NSString   * voice_url;
///展示文案
@property (nonatomic, copy) NSString   * notice;
///审核状态 0 未审核 1审核通过 2审核驳回
@property (nonatomic, copy) NSString   * status;
///遇见库状态 0 未加入 1加入
@property (nonatomic, copy) NSString   * yujian_status;
///驳回原因
@property (nonatomic, copy) NSString   * reason;
//创建时间
@property (nonatomic, copy) NSString   * created_at;
///审核时间
@property (nonatomic, copy) NSString   * updated_at;

///价格区间
@property (nonatomic, strong) NSArray  *  price_list;
///当前价格
@property (nonatomic, copy) NSString   * set_price;

@property (nonatomic, copy) NSString   * unit;
//是否冻结
@property (nonatomic, assign) NSInteger    is_freeze ;

//接单使用
@property (nonatomic, assign) NSInteger    select;

@property (nonatomic, copy) NSString   * title;
@property (nonatomic, copy) NSString   * is_type;


@end

NS_ASSUME_NONNULL_END
