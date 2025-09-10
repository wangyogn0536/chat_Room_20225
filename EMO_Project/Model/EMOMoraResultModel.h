//
//  EMOMoraResultModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/11.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMoraResultModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * nickname;
@property (nonatomic, copy) NSString   * avatar;
@property (nonatomic, copy) NSString   * obj_nickname;
@property (nonatomic, copy) NSString   * obj_avatar;
@property (nonatomic, copy) NSString   * user_type_name;
@property (nonatomic, copy) NSString   * user_type_img;
@property (nonatomic, copy) NSString   * obj_user_type_name;
@property (nonatomic, copy) NSString   * obj_user_type_img;
@property (nonatomic, copy) NSString   * created_at;


@property (nonatomic, assign) NSInteger   num;
@property (nonatomic, assign) NSInteger   win_num;
@property (nonatomic, assign) NSInteger   user_type;
@property (nonatomic, assign) NSInteger   obj_user_type;
@property (nonatomic, assign) NSInteger   win_type;
@property (nonatomic, assign) NSInteger   user_id;
@property (nonatomic, assign) NSInteger   obj_user_id;



@end

NS_ASSUME_NONNULL_END
