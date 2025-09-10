//
//  EMOHomeRoomModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/20.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMOUserInfoModel;
@interface EMOHomeRoomModel : EMOBaseModel


/** 头像  */
@property (nonatomic, copy) NSString   * cover_url;
/** 名称  */
@property (nonatomic, copy) NSString   * nickname;
@property (nonatomic, copy) NSString   * sex;

/** id  */
@property (nonatomic, assign) NSInteger    room_id;
@property (nonatomic, assign) NSInteger    roomid;
@property (nonatomic, assign) NSInteger    number;


/** 频道类型  */
@property (nonatomic, copy) NSString   * channel_name;
/** 房间名称  */
@property (nonatomic, copy) NSString   * room_name;
@property (nonatomic, copy) NSString   * name;
/** 放假密码  */
@property (nonatomic, assign) BOOL   pwd;
/** 热度  */
@property (nonatomic, assign) NSInteger    heat;

@property (nonatomic, copy) NSString   * note;

/** 房间tag图标  */
@property (nonatomic, strong) NSString   * label_url;

@property (nonatomic, strong) NSArray   * label;

@property (nonatomic, strong) NSArray   * tempPeople;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;

/* <#statements#> **/
@property (nonatomic, copy) NSArray<EMOUserInfoModel *>   * online_list;

/* <#statements#> **/
@property (nonatomic, assign) NSInteger    online_user_num;

@end

NS_ASSUME_NONNULL_END
