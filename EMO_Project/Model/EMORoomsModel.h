//
//  EMORoomsModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomsModel : EMOBaseModel

@property (nonatomic, assign) NSInteger    room_id;

@property (nonatomic, assign) NSInteger    user_id;

@property (nonatomic, copy) NSString   * room_name;
@property (nonatomic, copy) NSString   * cover_url;

@property (nonatomic, assign) NSInteger    status;

@property (nonatomic, assign) NSInteger    number;

@property (nonatomic, assign) NSInteger    heat;

@property (nonatomic, copy) NSString   * pwd;

@property (nonatomic, copy) NSString   * channel_id;


@property (nonatomic, copy) NSString   * label_url;

@property (nonatomic, strong) EMOUserInfo   * creater;

//mange_list

@property (nonatomic, copy) NSString   * avatar;
@property (nonatomic, assign) NSInteger    online_user_num;
@property (nonatomic, copy) NSString   * nickname;
@property (nonatomic, strong) NSArray   * label;
/** 1个人 2官方  */
@property (nonatomic, assign) NSInteger    room_type;

@end

NS_ASSUME_NONNULL_END
