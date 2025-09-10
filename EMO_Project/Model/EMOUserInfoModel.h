//
//  EMOUserInfoModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN
@class EMOListModel;
@class EMOSkillModel;
@class EMONotifyConfigModel;
@class EMOUserLevelModel;
@class EMONobleModel;

@interface EMOUserInfoModel : EMOBaseModel

/** 用户手机  */
@property (nonatomic, assign) NSInteger    mobile;
/** 用户ID  */
@property (nonatomic, assign) NSInteger    user_id;

/** 用户靓号 等于0就是无靓号  */
@property (nonatomic, assign) NSInteger    number;
/** 用户性别0未知 1男 2女  */
@property (nonatomic, assign) NSInteger    sex;
/** 金币余额  */
@property (nonatomic, assign) NSInteger    money;
/** 年龄  */
@property (nonatomic, assign) NSInteger    age;
/** 关注数量  */
@property (nonatomic, assign) NSInteger    follow_count;
/** 粉丝数量  */
@property (nonatomic, assign) NSInteger    fen_count;
/** 访客数量  */
@property (nonatomic, assign) NSInteger    visitor_count;
/** 语音签名时间  */
@property (nonatomic, assign) NSInteger    voice_time;

@property (nonatomic, copy) NSString   * im_token;

/** 用户昵称  */
@property (nonatomic, copy) NSString   * nickname;
/** 用户头像  */
@property (nonatomic, copy) NSString   * avatar;
/** 个性签名  */
@property (nonatomic, copy) NSString   * autograph;
/** 声音签名  */
@property (nonatomic, copy) NSString   * voice_sign;
/** 生日  */
@property (nonatomic, copy) NSString   * birth;
/** 形象照  */
@property (nonatomic, copy) NSArray   * img_list;

/** 图片资源  */
@property (nonatomic, copy) NSArray   * album_url;

/** 省  */
@property (nonatomic, copy) NSString   * province;

/** 城市  */
@property (nonatomic, copy) NSString   * city;
/** 星座  */
@property (nonatomic, copy) NSString   * constellation;
/** 性别是否上锁  */
@property (nonatomic, assign) BOOL    sex_lock;
/** vip特权  */
@property (nonatomic, assign) NSInteger    group_id;
/** 是否关注  */
@property (nonatomic, assign) BOOL    is_follow;

/** 是否被拉黑  */
@property (nonatomic, assign) BOOL    is_black;
@property (nonatomic, assign) BOOL    show_center;

/** 访问时间  */
@property (nonatomic, copy) NSString   * created_at;
/** 访问的日志内容  */
@property (nonatomic, copy) NSString   * type;
/** 会员标识  */
@property (nonatomic, copy) NSString   * medal_url;
/** 贵族图标  */
@property (nonatomic, copy) NSString   * noble_img;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * level_img;

@property (nonatomic, strong) EMOUserLevelModel   * level_info;

@property (nonatomic, strong) EMONobleModel   * nobel_info;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    total_num;
/** 头像框  */
@property (nonatomic, copy) NSString   * seat_url;
/** 头像框  */
@property (nonatomic, copy) NSString   * avatar_frame;
@property (nonatomic, assign) NSInteger    wheat;

/** 音色  */
@property (nonatomic, copy) NSString   * sound;

/** 当前所在房间  */
@property (nonatomic, strong) EMOHomeRoomModel   * curr_room;

@property (nonatomic, strong) NSArray <EMOHomeRoomModel *>   * room;

/** 资料是否正在审核中  */
@property (nonatomic, assign) BOOL    is_shenhe;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    cp_aim;

///** <#statements#>  */
@property (nonatomic, copy) NSArray <EMOListModel *>  * personality;

@property (nonatomic, copy) NSArray <EMOSkillModel *>  * skill_info;

@property (nonatomic, strong) EMONotifyConfigModel   * nofity_yujian;

/** 新增粉丝  */
@property (nonatomic, assign) NSInteger    new_fen_count;

/** 新增访客  */
@property (nonatomic, assign) NSInteger    new_visitor_count;

/// 距离
@property (nonatomic, assign) CGFloat    distance;


@property (nonatomic, assign) NSInteger    transfer_status;



//level_info
//nobel_info
@end

NS_ASSUME_NONNULL_END
