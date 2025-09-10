//
//  EMOOrderModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/8.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOOrderModel : EMOBaseModel

@property (nonatomic, copy) NSString   * orderId;

@property (nonatomic, copy) NSString   * nickname;

@property (nonatomic, copy) NSString   * avatar;

@property (nonatomic, copy) NSString   * play_nickname;

@property (nonatomic, copy) NSString   * play_avatar;

@property (nonatomic, copy) NSString   * sn;

@property (nonatomic, copy) NSString   * order_title;

@property (nonatomic, copy) NSString   * user_id;

@property (nonatomic, copy) NSString   * price;

@property (nonatomic, copy) NSString   * created_at;

@property (nonatomic, assign) NSInteger    status;

@property (nonatomic, assign) NSInteger    is_order;

@property (nonatomic, copy) NSString   * skill_id;

@property (nonatomic, copy) NSString   * meet_card_id;

@property (nonatomic, copy) NSString   * play_user_id;

@property (nonatomic, copy) NSString   * order_type;

@property (nonatomic, copy) NSString   * unit;

@property (nonatomic, copy) NSString   * num;

@property (nonatomic, copy) NSString   * order_type_name;

@property (nonatomic, copy) NSString   * updated_at;

@property (nonatomic, copy) NSString   * accepted_at;
@property (nonatomic, copy) NSString   * end_time;

@property (nonatomic, copy) NSString   * voice_name;
@property (nonatomic, copy) NSString   * remarks;

@property (nonatomic, copy) NSString   * certification_skill_price;

@property (nonatomic, copy) NSString   * is_yujian;


@end

NS_ASSUME_NONNULL_END
