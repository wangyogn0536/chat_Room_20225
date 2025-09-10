//
//  EMOMoraUserModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/11.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMoraUserModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;
@property (nonatomic, copy) NSString   * nickname;
@property (nonatomic, copy) NSString   * type_img;
@property (nonatomic, copy) NSString   * type_name;
@property (nonatomic, copy) NSString   * readme;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    user_id;
@property (nonatomic, assign) NSInteger    type;

/** 0平局  1失败 2胜利  */
@property (nonatomic, assign) NSInteger    win_type;
// 获得金币
@property (nonatomic, assign) NSInteger    get_coin;

@end

NS_ASSUME_NONNULL_END
