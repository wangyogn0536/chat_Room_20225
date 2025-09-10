//
//  EMORecomentUserModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/9.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORecomentUserModel : EMOBaseModel

@property (nonatomic, copy) NSString   * recomentId;

@property (nonatomic, copy) NSString   * nickname;

@property (nonatomic, copy) NSString   * avatar;

@property (nonatomic, copy) NSString   * sex;

@property (nonatomic, copy) NSString   * city;

@property (nonatomic, copy) NSString   * province;
///已经被抢了几次
@property (nonatomic, copy) NSString   * frequency;

@property (nonatomic, copy) NSString   * created_at;

@property (nonatomic, copy) NSString   * note;

@property (nonatomic, copy) NSString   * word_time;

@end

NS_ASSUME_NONNULL_END
