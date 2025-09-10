//
//  EMORoomRankModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/2.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMOUserLevelModel;


@interface EMORoomRankModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;
@property (nonatomic, copy) NSString   * level_img;
@property (nonatomic, copy) NSString   * nickname;
@property (nonatomic, copy) NSString   * birth;
@property (nonatomic, copy) NSString   * constellation;

@property (nonatomic, strong) EMOUserLevelModel   * level;

@property (nonatomic, strong) EMOUserLevelModel   * level_info;

@property (nonatomic, strong) EMONobleModel   * nobel_info;
@property (nonatomic, strong) EMONobleModel   * noble_info;


/** <#statements#>  */
@property (nonatomic, assign) NSInteger    number;
@property (nonatomic, assign) NSInteger    total_num;
@property (nonatomic, assign) NSInteger    age;
@property (nonatomic, assign) NSInteger    user_id;
@property (nonatomic, assign) NSInteger    sex;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    shang;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    rank;

@end

NS_ASSUME_NONNULL_END
