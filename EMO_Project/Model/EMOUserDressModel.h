//
//  EMOUserDressModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/4.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOUserDressModel : EMOBaseModel
///头像框
@property (nonatomic, copy) NSString   * seat_url;
///进场动画
@property (nonatomic, copy) NSString   * join_url;
///座驾
@property (nonatomic, copy) NSString   * car_url;
///气泡
@property (nonatomic, copy) NSString   * bubble_url;
///名片
@property (nonatomic, copy) NSString   * card_url;


@end

NS_ASSUME_NONNULL_END
