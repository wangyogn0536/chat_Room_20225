//
//  EMOYujianCardModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOYujianCardModel : EMOBaseModel

@property (nonatomic, copy) NSString   * cardId;

@property (nonatomic, copy) NSString   * title;

@property (nonatomic, copy) NSString   * price;

@property (nonatomic, copy) NSString   * first_price;

@property (nonatomic, copy) NSString   * card_url;

@property (nonatomic, copy) NSString   * rule;

@property (nonatomic, copy) NSString   * timbre_id;

@property (nonatomic, copy) NSString   * voice_url;

@property (nonatomic, copy) NSString   * voice_name;

@property (nonatomic, copy) NSString   * notice;

@property (nonatomic, strong) NSString   * sex;


@property (nonatomic, strong) NSString   * skill_id;
@property (nonatomic, strong) NSString   * is_yujian;



@end

NS_ASSUME_NONNULL_END
