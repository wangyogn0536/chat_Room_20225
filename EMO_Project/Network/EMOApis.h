//
//  EMOApis.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#ifndef EMOApis_h
#define EMOApis_h

// 是否测试环境 0：正式 1：测试
#define EMO_TEST_ENVIRONMENT     0

#if EMO_TEST_ENVIRONMENT //测试

#define     SERVICE_RSA_PUBLICKEY            @"-----BEGIN PUBLIC KEY-----\nMIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAvC3+fs5RR/2Lr23j1M3C\n9zqtxr6Ib07ZnkyttOel/zzZb1zjvNWExMxb/MOySxj4V3CKZDtTiGAxBwhKipIr\noJCo3xPHLZ/yMpK663oV1M3ueWFbx9AeTSiT/DPE5vegnd9v5Kgg8D5X7jb+ZlIR\n1srw9YHTY+bfSwfbNjn8btXLpp8CWbCyqth43PGmiU+yUp89YwlMvmOxBQcu/BIX\nXkclhH1uraZi5ALBDKzB1v3S4euhozINGNMrR6s+c/IuBKQ4iZi6MK5/JGAKHMq+\n2Wdt0AJFHyLY/AnDqs+5bYrYUqmy0XBxUwd4IODzpM7t8QFpG6wRqhJHFpX2HORW\nZSOMkgLZsBXaiMbWFLYN0bJkNFTuf3Vr32WwyvtXQjQLPUrqEnQok68oPgMM5NUd\nQstEkgZhVBs4cJSCdNeyZwYZ8jzy1YXhtd3qSiT9s5ElFSZIXtqZ365saGgpcwWY\nKBTzxhntGo83n+GHIA/f6SG7HlDHIHHTcppnLRPqcwCtVUIgOP5ivrFsxXrnJFLj\npuKfdhUFXU0y8vrWSe9u3KZs/m6RMZ9WfvcUYZRorHwUacSG1haVY4pNQOrMAwPV\nA+EvVS6AevFXTO9YBkApyG2BOP1/sa1zmK3ofE7RvFe7FcRsy9b8IqPk9GwL117q\nyvAgSifvh1a+FbSYP/SSfGECAwEAAQ==\n-----END PUBLIC KEY-----"

#define     LOCAL_RSA_PUBLICKEY         @"-----BEGIN PRIVATE KEY-----\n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\n8Txz6ECF3ixk30OJ9ENMKwABYOMffcc=\n-----END PRIVATE KEY-----"

    #define     PSW_AES_KEY                   @"jlRditwmQs3EbNqL"

//    #define     HTTP                          @"http://192.168.2.200:9501"

#define     HTTP                          @"http://miyin-api.123451234.cn"

    #define     HTTP_WEB                      @"http://miyin.123451234.cn"


#else //正式
//客户端RSA公钥
#define     SERVICE_RSA_PUBLICKEY            @"-----BEGIN PUBLIC KEY-----MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAtJ1tcjp/lvdhFjijvZgq/UasHQ4vwpAjqqNdMuwHgCuG3Mj0yFhAB7f2UhqCRbAOaDipzGFtU+FJHwVJ6MPPbLAMPvCHmTuj586DBJcdwC4Ogbzaa5vbR+pPIIJiEk288qO+y8nuiv3amE/N/vIXE/JKA6k/voyjMrPjPPljmzXGXdie/Rct4k8r8opO8+VDHqMfV3DWKM1mUTEdH2gX0SpzwkZRu5ufs7+RDCwqXJqDNm4XiJ07sLGc9bAgHH1k4j8OUwabzL0lcmE6f9s5FyJlQKipmrVCnPcdjed/aGCbQebir97WTgzoh7GY0C9SOOYEcDlFikb5qf3MZHYMvg1iOVfos+Aj2Rigo/Ie7xTwzBVOcY+6tSnJPwKbLSjGd6Nn5xk9jj3FmAUQjVyO99gZGGysTLhCB8V/qHwAPj6MblvauWU+iLWdG47DYxKSBqUU8g6fuI15yx9I0Lj9mwG+GAX10ih8fdAEewbF4Z9rE3C4IHWhaZCL8IEb6c/IBq7SKmXp5xsOGNK7ob3j/lo+nuCW30wT0kmO5IYg3xVv5dYso8XJcLc9FmihoPJvqM+4hyIs3/HGcf/AB1e3yvQKCdmjoQs7cTsn2l+K5TmsxfvDKCopZGUbNX9rF155zK/K1+g4w3D3gkjgVxYdZMesfWSeIjlweu54Cqsmb2UCAwEAAQ==-----END PUBLIC KEY-----"
//客户端RSA私钥
#define     LOCAL_RSA_PUBLICKEY         @"-----BEGIN PRIVATE KEY-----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-----END PRIVATE KEY-----"

 
    #define     PSW_AES_KEY                   @"rUmzADFWIGOpxlsX"
//    #define     HTTP                          @"https://mt-a.ququyuyin.xyz"
    #define     HTTP                          @"http://8.130.149.185:99"
    #define     HTTP_WEB                      @"https://leyou.yingling88.cn"

#endif


/**  时间戳  */
static NSString * const GET_Time = @"http://api.m.taobao.com/rest/api3.do?api=mtop.common.getTimestamp";

/**  用户登录 1 */
static NSString * const api_login = @"/auth/login";
/// 图形验证
static NSString * const api_system_verification = @"/system/verification";

/**  获取短信验证码1  */
static NSString * const api_send_code = @"/system/send_code";
/**  设置用户信息1  */
static NSString * const api_update_user_info = @"/user/update";
/**  获取闪屏页1  */
static NSString * const api_flashscreen = @"/system/start";
/**  上传文件1  */
static NSString * const api_system_upload = @"/file/upload";
/**  获取轮播图  */
static NSString * const api_banner_list = @"/banner/get_list";
/**  分享上报  */
static NSString * const api_share_repprt = @"/system/share_repprt";
/**  获取频道列表1  */
static NSString * const api_channel_list = @"/room/channel_list";
/**  获取随机房间名1  */
static NSString * const api_get_rand_name = @"/room/get_rand_name";
/**  创建房间1  */
static NSString * const api_create_room = @"/room/create_room";
/**  获取房间列表  */
static NSString * const api_room_list = @"/room/room_list";
/**  搜索房间和用户  */
static NSString * const api_home_search = @"/system/search";
/**  加入房间1  */
static NSString * const api_join_room = @"/room/join_room";
/**  获取我得信息1  */
static NSString * const api_user_info = @"/user/info";
/**  删除用户形象照  */
static NSString * const api_delete_image = @"/user/delete_image";
/**  查看个人主页 1 */
static NSString * const api_user_homepage = @"/user/look_info";

/**  查看关注状态 1 */
static NSString * const api_user_is_follow = @"/follow/is_follow";


/**  查看资料卡  */
static NSString * const api_user_look_card = @"/user/look_card";

/**  查看用户头像昵称 1 */
static NSString * const api_user_userinfos = @"/user/userinfos";

/**  好友关注粉丝列表1  */
static NSString * const api_follower_list = @"/follow/list";
/**  关注取消关注1  */
static NSString * const api_follower_operate = @"/follow/operate";
/**  查看访客列表1  */
static NSString * const api_visit_list = @"/user/visit_list";
/**  三方发起充值 1 */
static NSString * const api_third_recharge = @"/order/recharge";
/**  我的钱包信息 1 */
static NSString * const api_my_wallet = @"/user/wallet";
/**  查询充值订单状态1  */
static NSString * const api_recharge_query = @"/order/recharge_query";
/**  充值记录 1 */
static NSString * const api_recharge_list = @"/user/recharge_list";
/**  提现记录1  */
static NSString * const api_wallet_withdrawal = @"/user/withdrawal_list";
/**  账户魅力明细1  */
static NSString * const api_wallet_profit_log = @"/user/diamond_log";
/**  魅力值兑换金币1  */
static NSString * const api_wallet_exchange = @"/user/diamond_exchange";
/**  用户账户绑定信息查询 1 */
static NSString * const api_bind_check = @"/user/bind_check";
/**  绑定提现信息1  */
static NSString * const api_bind_withdrawal_info = @"/user/bind_withdrawal_info";
/**  账号实名认证1  */
static NSString * const api_user_real_auth = @"/user/real_auth";
/**  绑定手机号1  */
static NSString * const api_user_bind_phone = @"/user/bind_phone";
/**  我的房间1  */
static NSString * const api_user_my_room = @"/room/my_room";
/**  我管理的房间1  */
static NSString * const api_user_my_manager_room = @"/room/my_manager_room";

/**  我的收藏房间1  */
static NSString * const api_user_my_collect_room = @"/room/my_collect";

/**  我的收藏房间1  */
static NSString * const api_user_my_visit_room = @"/room/my_visit_room";


/**  收藏房间或者取消收藏房间1  */
static NSString * const api_cancel_room_collect = @"/room/collect";
/**  设置密码1  */
static NSString * const api_set_password = @"/user/set_password";

/**  装扮商城首页1 */
static NSString * const api_mine_decorate_index = @"/decorate/index";

/**  装扮商城 1 */
static NSString * const api_mine_decorate = @"/decorate/list";
/**  装扮商城类型1 */
static NSString * const api_mine_decorate_kind_list = @"/decorate/kind_list";
/**  购买装扮 1 */
static NSString * const api_decorate_buy = @"/decorate/buy";
/**  我的装扮1  */
static NSString * const api_decorate_my = @"/decorate/my_decorate";
/**  使用装扮1  */
static NSString * const api_decorate_use = @"/decorate/use_decorate";
/**  取消装扮1  */
static NSString * const api_decorate_cancel = @"/decorate/cancel_decorate";
/**  表情组1  */
static NSString * const api_emoji_list = @"/system/emoji_list";
/**  获取房间信息1  */
static NSString * const api_room_detail = @"/room/room_info";
/**  房间上下麦  */
static NSString * const api_room_wheat = @"/room/wheat";
/**  获取声网token  */
static NSString * const api_agora_token = @"/agora/token";
/**  退出房间 直接关闭页面  */
static NSString * const api_room_close = @"/room/close";
/**  官方房关闭房间1  */
static NSString * const api_room_sociiaty_close = @"/room/close_room";
/**  锁麦/开麦（房主或管理）  */
static NSString * const api_room_lock_mike = @"/room/lock_mike";
/**  官方房关闭房间  */
static NSString * const api_room_sociaty_close = @"/room/sociaty_close";
/**  公屏开关控制（房主或者管理）  */
static NSString * const api_room_close_screen = @"/room/close_screen";
/**  下麦(房主或管理操作别人)  */
static NSString * const api_room_down_mike = @"/room/down_mike";
/**  清除麦序魅力值 1 */
static NSString * const api_room_clear_mike = @"/room/clear_mike_charm";
/**  设置麦位倒计时  */
static NSString * const api_room_wheat_down_time = @"/room/set_wheat_down_time";
/**  取消麦序到倒计时  */
static NSString * const api_room_cancle_down_time = @"/room/cancel_wheat_down_time";
/**  礼物列表1  */
static NSString * const api_room_gift_list = @"/gift/list";
/**  房间送礼1  */
static NSString * const api_room_gift_send = @"/reward/room_gift_reward";
/**  麦序打赏统计开关  */
static NSString * const api_room_mike_status = @"/room/mike_status";
/**  麦上成员列表1  */
static NSString * const api_room_wheat_user_info = @"/room/wheat_user_info";
/**  申请上麦  */
static NSString * const api_room_chat_apply = @"/room/chat_apply";
/**  申请上麦列表1  */
static NSString * const api_room_chat_apply_list = @"/room/apply_user_info";
/**  处理申请上麦  */
static NSString * const api_room_chat_audit_apply = @"/room/chat_audit_apply";
/**  房间信息修改1  */
static NSString * const api_room_update = @"/room/update";
/**  麦序关闭打开麦克风  */
static NSString * const api_room_chat_barley = @"/room/chat_barley";
/**  房间管理员列表 1 */
static NSString * const api_room_manager_list = @"/room/manager_list";
/**  房间在线用户列表1  */
static NSString * const api_room_user_list = @"/room/online_user_list";

/**  房间日志1  */
static NSString * const api_room_operate_dolog = @"/room/operate_dolog";

/**  设置管理员(房主权限)  1*/
static NSString * const api_room_manager_operate = @"/room/manager_operate";
/**  踢出房间  */
static NSString * const api_kick_our_room = @"/room/kick_out_room";
/**  日志记录  */
static NSString * const api_room_operate_log = @"/room/operate_log";
/**  封禁记录  */
static NSString * const api_room_kickout_log = @"/room/kickout_log";
/**  解除封禁1  */
static NSString * const api_room_remove_kickout = @"/room/remove_kickout";
/**  账户金币日志1  */
static NSString * const api_wallet_coin_log = @"/user/coin_log";
/**  礼物墙1  */
static NSString * const api_user_gift_wall_info = @"/user/gift_wall";
/**  黑名单列表  */
static NSString * const api_user_black_list = @"/user/black_list";
/**  解除拉黑  */
static NSString * const api_user_black_delete = @"/user/black_list_delete";
/**  添加黑名单  */
static NSString * const api_user_black_add = @"/user/black_list_add";
/**  私聊信息检测  */
static NSString * const api_chat_system_ship = @"/system/relationship";
/**  获取我的好友列表(纯用户ID)  */
static NSString * const api_user_ID_list = @"/follower/get_friend_id";
/**  话题列表  */
static NSString * const api_dynamic_get_topic = @"/dynamic/get_topic";
/**  发表动态  */
static NSString * const api_create_dynamic = @"/dynamic/create_dynamic";
/**  最新动态  */
static NSString * const api_dynamic_new = @"/dynamic/new_dynamic";
/**  关注动态  */
static NSString * const api_follow_dynamic = @"/dynamic/follow_dynamic";
/**  房间内榜单1  */
static NSString * const api_rank_room_list = @"/rank/room_rank";
/**  首页榜单1  */
static NSString * const api_rank_index_list = @"/rank/index_rank";
/**  家族内人员榜单1  */
static NSString * const api_rank_family_list = @"/guild/guild_room_rank";
/**  动态点赞  */
static NSString * const api_dynamic_fabulous = @"/dynamic/dynamic_fabulous";
/**  检测用户是否可以创建个人房  */
static NSString * const api_room_is_creat = @"/room/is_create_room";
/**  随机进入一个房间  */
static NSString * const api_room_matching = @"/room/matching";
/**  房间收入记录(只有房主有权限)  */
static NSString * const api_room_income = @"/room/income";
/**  房间收入按天进入查看记录  */
static NSString * const api_room_income_day = @"/room/income_day";
/**  个人动态  */
static NSString * const api_user_dynamic = @"/dynamic/user_dynamic";
/**  个人房列表  */
static NSString * const api_nomal_rooms = @"/room/nomal_room";
/**  系统消息 1 */
static NSString * const api_system_message_list = @"/system/message_list";

/**  动态详情  */
static NSString * const api_dynamic_content_detail = @"/dynamic/dynamic_content";
/**  话题动态  */
static NSString * const api_topic_dunamic = @"/dynamic/topic_dynamic";
/**  忘记密码检测1  */
static NSString * const api_system_forget_check = @"/auth/forget_check";
/**  忘记密码设置1  */
static NSString * const api_system_forget_pwd = @"/auth/forget_pwd";
/**  附近的人  */
static NSString * const api_nearby_list = @"/user/nearby_list";
/**  个人等级  */
static NSString * const api_user_level = @"/level/user_level";
/**  财富等级列表1  */
static NSString * const api_level_list = @"/level/fortune_readme";
/**  贵族列表 1 */
static NSString * const api_noble_list = @"/noble/list";
/**  贵族购买 1 */
static NSString * const api_noble_buy = @"/noble/buy";
/**  个性标签列表  */
static NSString * const api_user_personality = @"/user/personality";
/**  声鉴文字  */
static NSString * const api_appraisal_words = @"/appraisal/words";
/**  声鉴信息  */
static NSString * const api_appraisal_sound_user = @"/appraisal/sound_user";
/**  房间打赏日志  */
static NSString * const api_room_reward_log = @"/room/reward_log";
/**  处cp  */
static NSString * const api_cp_list = @"/cp/list";
/**  cp滑动上报  */
static NSString * const api_cp_report = @"/cp/report";
/**  收益提现  */
static NSString * const api_wellet_withdrawal = @"/user/withdrawal";
/**  音乐库列表1  */
static NSString * const api_music_list = @"/music/list";
/**  个人音乐库 1 */
static NSString * const api_user_music = @"/music/collect_list";
/**  增删个人音乐库1  */
static NSString * const api_modify_music = @"/music/collect";
/**  免打扰开关  */
static NSString * const api_disturb_switch = @"/disturb/switch";
/**  免打扰开关更改  */
static NSString * const api_disturb_change = @"/disturb/change";
/**  创建红包  */
static NSString * const api_redpakg_create = @"/redpakg/create";
/**  红包列表  */
static NSString * const api_redpakg_list = @"/redpakg/list";
/**  抢红包  */
static NSString * const api_redpakg_start = @"/redpakg/start";
/**  查看红包详情  */
static NSString * const api_redpakg_detail = @"/redpakg/detail";
/**  创建苹果支付订单  1*/
static NSString * const api_apple_create_order = @"/order/create_recharge_order";
/**  验证苹果支付订单 1 */
static NSString * const api_apple_pay_transaction = @"/order/apple_pay_transaction";
/**  删除动态  */
static NSString * const api_del_dynamic = @"/dynamic/del_dynamic";
/**  红包明细  */
static NSString * const api_redpakg_record = @"/redpakg/record";
/**  家族审核状态1  */
static NSString * const api_guild_status = @"/guild/guild_status";

/**  家族(搜素)1  */
static NSString * const api_guild_search = @"/guild/search_list";
/**  家族广场列表1  */
static NSString * const api_guild_list = @"/guild/list";
/**  创建家族1  */
static NSString * const api_creat_guild = @"/guild/create_guild";
/**  家族信息1  */
static NSString * const api_guild_content = @"/guild/detail";
/**  我的家族1  */
static NSString * const api_guild_mineGuildId = @"/guild/get_user_guild";
/**  退出家族1  */
static NSString * const api_guild_out = @"/guild/out";
/**  家族成员列表 1 */
static NSString * const api_guild_user = @"/guild/person_list";
/**  加入家族1  */
static NSString * const api_in_guild = @"/guild/apply_join";

///接受家族邀约 1
static NSString * const api_guild_accept_anchor = @"/guild/accept_anchor";

/**  修改家族资料  */
static NSString * const api_update_guild = @"/guild/update_guild";
/**  退出家族  */
static NSString * const api_out_guild = @"/guild/out";

/**  加入家族列表  */
static NSString * const api_in_guild_list = @"/guild/in_guild_list";
/**  退出家族列表  */
static NSString * const api_out_guild_list = @"/guild/out_guild_list";
/**  加入家族审核  */
static NSString * const api_in_guild_reply = @"/guild/in_guild_reply";
/**  家族审核状态  */
static NSString * const api_out_guild_reply = @"/guild/out_guild_reply";
/**  添加评论  */
static NSString * const api_add_comment = @"/comment/comment";
/**  评论点赞  */
static NSString * const api_comment_fabulous = @"/comment/comment_fabulous";
/**  一级评论列表  */
static NSString * const api_comment_list_one = @"/comment/comment_list_one";
/**  二级评论列表  */
static NSString * const api_comment_list_two = @"/comment/comment_list_two";
/**  抽奖配置信息  */
static NSString * const api_lottery_info = @"/lottery/info";
/**  开始抽奖(客户端严格控制必须请求有数据返回之后才能二次请求)  */
static NSString * const api_lottery_start = @"/lottery/start";
/**  抽奖历史记录  */
static NSString * const api_lottery_history = @"/lottery/history";
/**  背包礼物 1 */
static NSString * const api_user_backpack = @"/user/backpack";
/**  背包送礼1  */
static NSString * const api_room_backpack_send = @"/reward/room_backpack_reward";
///**  收到礼物  */
//static NSString * const api_userdetailed_received = @"/UserDetailed/received";
/**  送出礼物 /收到礼物 */
static NSString * const api_user_gift_record = @"/user/gift_record";
/**  账号注销1  */
static NSString * const api_user_abolish = @"/user/abolish";
/**  系统版本  */
static NSString * const api_system_version = @"/system/version";
/**  盲盒列表  */
static NSString * const api_manghe_list = @"/manghe/list";
/**  盲盒送礼  */
static NSString * const api_manghe_start = @"/manghe/start";
/**  购买抽奖次数  */
static NSString * const api_lottery_buy = @"/lottery/buy";
/**  手气榜单  */
static NSString * const api_lottery_rank = @"/lottery/luck_rank";
/**  编辑活动信息  */
static NSString * const api_ewm_activity_update = @"/room/ewm_activity_update";
/**  用户视角点击二维码活动  */
static NSString * const api_ewm_activity_detail = @"/room/ewm_activity_detail";
/**  解锁送礼  */
static NSString * const api_room_ewm_send = @"/gift/room_ewm_send";
/**  查看信息(房主操作)  */
static NSString * const api_ewm_activity = @"/room/ewm_activity";

/**  大转盘配置信息  */
//static NSString * const api_rotor_info = @"/rotor/info";
///**  大转盘开始抽奖  */
//static NSString * const api_rotor_start = @"/rotor/start";
///**  大转盘历史记录  */
//static NSString * const api_rotor_history = @"/rotor/history";
///**  大转盘手气榜  */
//static NSString * const api_rotor_luck_rank = @"/rotor/luck_rank";

/**  扭蛋配置信息  */
//static NSString * const api_gashapon_info = @"/gashapon/info";
///**  扭蛋开始抽奖  */
//static NSString * const api_gashapon_start = @"/gashapon/start";
///**  扭蛋历史记录  */
//static NSString * const api_gashapon_history = @"/gashapon/history";
///**  扭蛋手气榜  */
//static NSString * const api_gashapon_luck_rank = @"/gashapon/luck_rank";

/**  高级扭蛋开始抽奖  */
//static NSString * const api_gashapon_senior_start = @"/gashapon_senior/start";
///**  高级扭蛋配置信息  */
//static NSString * const api_gashapon_senior_info = @"/gashapon_senior/info";
///**  高级扭蛋历史记录  */
//static NSString * const api_gashapon_senior_history = @"/gashapon_senior/history";
///**  高级扭蛋手气榜  */
//static NSString * const api_gashapon_senior_luck_rank = @"/gashapon_senior/luck_rank";

/**  获取配置信息1  */
static NSString * const api_egg_info = @"/egg/info";
/**  开始抽奖1  */
static NSString * const api_egg_start = @"/egg/start";
/**  历史记录1  */
static NSString * const api_egg_history = @"/egg/history";
/**  手气榜1  */
static NSString * const api_egg_luck_rank = @"/egg/luck_rank";

/**  背包送礼一键全送  */
static NSString * const api_room_backpack_clear = @"/reward/clear_backpack";
/**  转账1  */
static NSString * const api_transfer_account = @"/user/transfer_account";

/**  配置信息1  */
static NSString * const api_guessing_info = @"/guessing/info";
/**  发起猜拳1  */
static NSString * const api_guessing_create = @"/guessing/create";
/**  当前进行中猜拳列表 1 */
static NSString * const api_guessing_list = @"/guessing/list";
/**  查看对局信息1  */
static NSString * const api_guessing_detail = @"/guessing/detail";
/**  参与猜拳1  */
static NSString * const api_guessing_participate = @"/guessing/participate";
/**  个人记录1  */
static NSString * const api_guessing_record = @"/guessing/record";

/**  当前预言信息  */
static NSString * const api_prophesy_guessing_info = @"/prophesy_guessing/info";
/**  押注  */
static NSString * const api_prophesy_guessing_participate = @"/prophesy_guessing/participate";
/**  历史记录  */
static NSString * const api_prophesy_guessing_record = @"/prophesy_guessing/record";
/**  拉取开奖信息  */
static NSString * const api_prophesy_guessing_openinfo = @"/prophesy_guessing/openinfo";
/**  期数记录  */
static NSString * const api_prophesy_guessing_stage_list = @"/prophesy_guessing/stage_list";

/**  发送点对点消息  */
static NSString * const api_system_send = @"/system/msg_send";
/**  发送群组消息  */
static NSString * const api_system_group_msg_send = @"/system/group_msg_send";
/**  首页列表  */
static NSString * const api_system_index = @"/system/index";
/// 获取百度人脸token
static NSString * const api_baidu_token = @"/user/get_baidu_token";
/// 人脸实名验证
static NSString * const api_real_auth = @"/user/real_auth";
/// 上报地理位置坐标
static NSString * const api_report_area = @"/system/report_area";
/// 家族族长移除成员
static NSString * const api_remove_guild_user = @"/gulid/remove_guild_user";

#pragma mark 小纸条
/// 发布
static NSString * const api_notes_create_notes = @"/notes/create_notes";

/// 随机获取小纸条1
static NSString * const api_notes_rand_notes = @"/notes/rand_notes";
/// 删除小纸条
static NSString * const api_notes_del_notes = @"/notes/del_notes";
/// 灵感弹幕
static NSString * const api_notes_get_inspiration = @"/notes/get_inspiration";
/// 小纸条剩余的次数
static NSString * const api_notes_getNumber = @"/notes/left_notes_number";

/// 小纸条剩余的次数清空
static NSString * const api_notes_clear_number = @"/notes/clear_number";

#pragma mark 技能审核

///技能列表
static NSString * const api_verify_verify_list = @"/verify/verify_list";

///音色列表
static NSString * const api_verify_voice_list = @"/verify/voice_list";

///新人引导审核提交
static NSString * const api_verify_skill_new_verify = @"/verify/skill_new_verify";

///技能审核提交
static NSString * const api_verify_skill_verify = @"/verify/skill_verify";


///技能审核详情
static NSString * const api_verify_skill_status = @"/verify/skill_status";

///技能审核修改
static NSString * const api_verify_skill_edit = @"/verify/skill_edit";

///取消技能审核
static NSString * const api_verify_skill_cancel = @"/verify/skill_cancel";

#pragma mark 大神中心

///用户审核后的技能列表
static NSString * const api_verify_my_skill_list = @"/verify/my_skill_list";

///获取技能设置价格页面数据
static NSString * const api_verify_my_verify_detail = @"/verify/verify_detail";

///技能设置价格
static NSString * const api_verify_my_set_price = @"/verify/set_price";

///大神中心首页数据
static NSString * const api_verify_config_list = @"/verify/config_list";

///通知列表
static NSString * const api_verify_notify_config_list = @"/verify/notify_config_list";

///接单 列表
static NSString * const api_verify_order_taking_list = @"/verify/order_taking_list";

///派单  列表
static NSString * const api_verify_order_dispatch_list = @"/verify/order_dispatch_list";

///通知设置
static NSString * const api_verify_set_config_status = @"/verify/set_config_status";

///通知手机设置
static NSString * const api_verify_edit_notify_mobile = @"/verify/edit_notify_mobile";

#pragma  房间列表
/**  首页轮播  */
static NSString * const api_banner_index = @"/banner/index";

/**  房间轮播  */
static NSString * const api_banner_room = @"/banner/room";

///游戏分类
static NSString * const api_room_game_category = @"/room/game_category";

///扩列房间
static NSString * const api_room_expansion_room = @"/room/expansion_room";

/**  热门房间1  */
static NSString * const api_hot_room = @"/room/hot_room";
/**  新厅推荐1  */
static NSString * const api_room_new_room = @"/room/new_room";
/**  达人推荐1  */
static NSString * const api_room_talent_room = @"/room/talent_room";


/**  按游戏ID随机进房  */
static NSString * const api_random_game_room = @"/room/random_game_room";

///娱乐和聊天室按指定频道获取房间列表
static NSString * const api_room_channel_room = @"/room/channel_room";

///置顶房间 1
static NSString * const api_room_top_room = @"/room/top_room";

///娱乐随机进房标签 1
static NSString * const api_room_random_label = @"/room/random_label";

///娱乐随机进房1
static NSString * const api_room_random_label_room = @"/room/random_label_room";

///live房间列表 1
static NSString * const api_room_live_room = @"/room/live_room";


///订单列表
static NSString * const api_order_order_list = @"/playwith/order_list";

///订单详情
static NSString * const api_order_order_detail = @"/playwith/order_detail";

///订单完成
static NSString * const api_order_finish_order = @"/playwith/finish_order";

///订单取消
static NSString * const api_order_cancel_order = @"/playwith/cancel_order";

///接受订单
static NSString * const api_order_accept_order = @"/playwith/accept_order";

///投诉订单
static NSString * const api_order_complaint_order = @"/playwith/complaint_order";


///新人引导列表
static NSString * const api_order_get_new_user = @"/playwith/get_new_users";

///新人引导抢单
static NSString * const api_order_new_order = @"/playwith/new_order";

///匹配单类型
static NSString * const api_order_get_types = @"/playwith/get_types";

///匹配单列表
static NSString * const api_order_get_dispatch_lists = @"/playwith/get_dispatch_list";
/// 匹配下单
static NSString * const api_order_dispatch_order = @"/playwith/dispatch_order";


///订单中心抢单
static NSString * const api_order_orders_center_dispatch = @"/playwith/orders_center_dispatch";

///订单中心派单
static NSString * const api_order_orders_center_taking = @"/playwith/orders_center_taking";

///订单中心抢单 匹配抢单
static NSString * const api_order_get_dispatch_order = @"/playwith/get_dispatch_order";

///指定单用户技能
static NSString * const api_verify_order_skill_list = @"/verify/order_skill_list";

///指定单 最后一条订单
static NSString * const api_playwith_get_last_order = @"/playwith/get_last_order";

///聊天回调
static NSString * const api_playwith_callback_chat = @"/playwith/callback_chat";


///指定单 下单
static NSString * const api_playwith_order = @"/playwith/order";

///匹配单 换一位
static NSString * const api_playwith_exchange_dispatch = @"/playwith/exchange_dispatch";

///匹配单取消
static NSString * const api_playwith_cancel_dispatch = @"/playwith/cancel_dispatch";
///在通话的页面中 陪玩提醒,老板提醒
static NSString * const api_playwith_get_meettips = @"/playwith/get_meettips";


///指定单角标
static NSString * const api_playwith_get_orders_nums = @"/playwith/get_orders_nums";

///清除指定单角标
static NSString * const api_playwith_clear_orders_nums = @"/playwith/clear_orders_nums";


#endif /* EMOApis_h */
