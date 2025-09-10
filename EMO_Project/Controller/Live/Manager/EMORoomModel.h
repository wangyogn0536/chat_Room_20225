//
//  EMORoomModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/27.
//

#import "EMOBaseModel.h"
#import "EMOEnums.h"

NS_ASSUME_NONNULL_BEGIN
@class EMOUserInfo;
@class EMOWheatList;
@class EMORCRoomInfoModel;
@class EMORoomBackImgModel;
@class EMOSkillModel;
@class EMOUserDressModel;
@class EMOUserLevelModel;
@class EMONobleModel;
//房间信息
@interface EMORoomModel : EMOBaseModel

/** 房间靓号  */
@property (nonatomic, assign) NSInteger    number;
/** 房间ID  */
@property (nonatomic, assign) NSInteger    room_id;
/** 房间名称  */
@property (nonatomic, copy) NSString   * room_name;
/** 房间封面图  */
@property (nonatomic, copy) NSString   * cover_url;
/** 房间背景图  */
@property (nonatomic, copy) NSString   * backimg_url;
/** 麦序模式0自由麦  1邀请上麦  */
@property (nonatomic, assign) EMORoomWheatType    wheat_type;
/** 热度  */
@property (nonatomic, assign) NSInteger    heat;
/** 房间类型  1个人房  2官方房  */
@property (nonatomic, assign) EMORoomLiveType    room_type;
/** 房间模板 1默认是7麦位  */
@property (nonatomic, assign) EMORoomTemplateType    template_type;
/** /在线人数  */
@property (nonatomic, assign) NSInteger    online_user_num;
/** 房间密码  */
@property (nonatomic, copy) NSString    *pwd;
/** 是否关闭公屏  1关闭了  */
@property (nonatomic, assign) NSInteger    is_close_screen;
/** 是否开启了魅力值  */
@property (nonatomic, assign) NSInteger    charm_status;
/** 等待上麦人数  */
@property (nonatomic, assign) NSInteger    apply_count;
/** 房间公告  */
@property (nonatomic, copy) NSString   * note;
/** 房间模式  */
@property (nonatomic, assign) NSInteger   channel_id;
/** 是否有红包  */
@property (nonatomic, assign) NSInteger    is_redpakg;
/** 房间背景图  */
@property (nonatomic, strong) NSArray<EMORoomBackImgModel *> *backimg_list;


@end

@interface EMORoomBackImgModel : EMOBaseModel

@property (nonatomic, copy) NSString    *imageId;

@property (nonatomic, copy) NSString    *name;

@property (nonatomic, copy) NSString    *img_url;

@property (nonatomic, copy) NSString    *price;

@property (nonatomic, copy) NSString    *sort;

@property (nonatomic, copy) NSString    *status;

@end

@interface EMORCRoomInfoModel : EMOBaseModel
 
/** 房主位  */
@property (nonatomic, assign) NSInteger    showOwnerSeat;
/** 是否关闭公屏  */
@property (nonatomic, assign) NSInteger    is_close_screen;
///房间密码
@property (nonatomic, copy) NSString   * password;

///房间名称
@property (nonatomic, copy) NSString   * roomName;
///房间公告
@property (nonatomic, copy) NSString   * note;
///房间头像
@property (nonatomic, copy) NSString   * roomCoverImage;
///房间背景
@property (nonatomic, copy) NSString   * roomBackgroundImage;

@end

// 房主信息 、个人信息
@interface EMOUserInfo : EMOBaseModel

/** 房主ID  */
@property (nonatomic, assign) NSInteger    user_id;
/** 房主昵称  */
@property (nonatomic, copy) NSString   * nickname;
/** 房主头像  */
@property (nonatomic, copy) NSString   * avatar;
/** 头像框  */
@property (nonatomic, copy) NSString   * avatar_frame;
/** 座驾  */
@property (nonatomic, copy) NSString   * zuojia_url;
/** 进场特效  */
@property (nonatomic, copy) NSString   * join_url;
/** 房主头饰  */
@property (nonatomic, copy) NSString   * seat_url;
///进场特效座位框
@property (nonatomic, strong) EMOUserDressModel   * dress_info;
///等级
@property (nonatomic, strong) EMOUserLevelModel   * level_info;
//爵位
@property (nonatomic, strong) EMONobleModel   * nobel_info;

/** 性别 1男  */
@property (nonatomic, assign) NSInteger    sex;
/** 靓号  */
@property (nonatomic, assign) NSInteger    number;
/** 房主在线状态 1在线  */
@property (nonatomic, assign) NSInteger    state;
/** 麦克风是否开启 1开启  */
@property (nonatomic, assign) NSInteger    is_wheat_fashen;
/** 魅力值  */
@property (nonatomic, assign) NSInteger    charm;
/** 0普通用户 1主持 2房主  */
@property (nonatomic, assign) NSInteger    manager;
/** 麦位序号  */
@property (nonatomic, assign) NSInteger    wheat;
/** 是否收藏  */
@property (nonatomic, assign) NSInteger    is_collect;
/** 贵族ID  */
@property (nonatomic, assign) NSInteger    noble_id;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    is_manager;
/** 房主是否开启魅力值统计  */
@property (nonatomic, assign) NSInteger    is_charm_status;

/** 是否欢迎过  */
@property (nonatomic, assign) NSInteger    isWelcome;

/** 会员标识  */
@property (nonatomic, copy) NSString   * medal_url;
/** 贵族图标  */
@property (nonatomic, copy) NSString   * noble_img;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * created_at;


@property (nonatomic, copy) NSArray <EMOSkillModel *>  * skill_info;


@property (nonatomic, assign) NSInteger    op_fjId;

@end



// 麦位信息
@interface EMOWheatList : EMOBaseModel

/** 麦位序号  */
@property (nonatomic, assign) NSInteger    wheat;
/** 是否开启魅力值统计  */
@property (nonatomic, assign) NSInteger    is_charm_status;
/** 是否开启倒计时  */
@property (nonatomic, assign) NSInteger    is_open_time;

@property (nonatomic, assign) NSInteger    time;
//
///** 个人详情  */
@property (nonatomic, strong) EMOUserInfo   * user_info;


@end

NS_ASSUME_NONNULL_END
