//
//  EMOEnums.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#ifndef EMOEnums_h
#define EMOEnums_h

typedef NS_OPTIONS(NSUInteger, EMOCornerRadius) {
    EMOCornerRadiusLeftTop = 1 << 0,
    EMOCornerRadiusRightTop = 1 << 1,
    EMOCornerRadiusLeftBottom = 1 << 2,
    EMOCornerRadiusRightBottom = 1 << 3,
    EMOCornerRadiusTop = EMOCornerRadiusLeftTop | EMOCornerRadiusRightTop,
    EMOCornerRadiusLeft = EMOCornerRadiusLeftTop | EMOCornerRadiusLeftBottom,
    EMOCornerRadiusRight = EMOCornerRadiusRightTop | EMOCornerRadiusRightBottom,
    EMOCornerRadiusBottom = EMOCornerRadiusRightBottom | EMOCornerRadiusLeftBottom,
    EMOCornerRadiusAll = ~0UL,
};

typedef NS_ENUM(NSInteger, EMOCornerPosition) {
    EMOCornerPositionTop,
    EMOCornerPositionLeft,
    EMOCornerPositionBottom,
    EMOCornerPositionRight,
    EMOCornerPositionAll
};

// 麦克风类型
typedef NS_ENUM(NSInteger, EMORoomMicType) {
    EMORoomManagerMic = 0,
    EMORoomOrdinaryMic = 1,
};

// 红包类型
typedef NS_ENUM(NSInteger, EMORoomRedPackage) {
    EMORoomRedPackageDefault = 0,
    EMORoomRedPackageSpecified = 1,
};

// 礼物类型
typedef NS_ENUM(NSInteger, EMORoomGiftType) {
    EMORoomGiftDefault = 0, // 普通
    EMORoomGiftBox, // 背包
    EMORoomGiftBlindBox, // 盲盒
};

// 礼物类型
typedef NS_ENUM(NSInteger, EMOMainpersonalityType) {
//    EMOMineTireType = 0, // 头饰
    EMOMainWheatType = 0, // 头饰
    EMOMainApproachType, // 进场
    EMOMineCarType, // 座驾


};

// 麦序模式
typedef NS_ENUM(NSInteger, EMORoomWheatType) {
    EMORoomFreeWheat = 0, // 自由麦
    EMORoomInvitationWheat, // 邀请上麦
};

// 麦序模式
typedef NS_ENUM(NSInteger, EMORoomLiveType) {
    EMORoomUserLiveType = 1, // 个人房
    EMORoomOfficialLiveType, // 官方房
};

// 房间模板
typedef NS_ENUM(NSInteger, EMORoomTemplateType) {
    EMORoomTemplateDefault = 1, // 默认是10麦位
    EMORoomTemplateBoss = 2, // 5人有老板
    EMORoomTemplateBossEmpty= 3, // 5人无老板
    EMORoomTemplateTwoTalk = 4, // 2 麦位
};

typedef NS_ENUM(NSInteger, EMORecordState)
{
    EMORecordState_Normal,          //初始状态
    EMORecordState_Recording,       //正在录音
    EMORecordState_ReleaseToCancel, //上滑取消（也在录音状态，UI显示有区别）
    EMORecordState_RecordCounting,  //最后10s倒计时（也在录音状态，UI显示有区别）
    EMORecordState_RecordTooShort,  //录音时间太短（录音结束了）
    EMORecordState_Cancel,  //录音时间太短（录音结束了）
};

// 钱包明细
typedef NS_ENUM(NSInteger, EMOActionWalletEvent) {
    EMOActionEventWalletConsumption = 1,         // 消费记录
    EMOActionEventWalletTopUp,                   // 充值记录
    EMOActionEventWalletExchange,                // 收入记录

};

// 魅力值明细
typedef NS_ENUM(NSInteger, EMOActionCharmEvent) {
    EMOActionEventCharmIncome = 0,              // 收入记录
    EMOActionEventCharmWithdrawal,              // 提现记录
    EMOActionEventCharmExchange,                // 兑换记录

};


// action 点击类型
typedef NS_ENUM(NSInteger, EMOActionEventType) {
    EMOActionEventRoomAnnouncement = 1000,      // 房间公告点击
    EMOActionEventRoomChatText,                 // 房间文字输入点击
    EMOActionEventRoomChatEmoji,                // 房间表情输入点击
    EMOActionEventRoomGifts,                    // 房间礼物按钮点击
    EMOActionEventRoomGiftShow,                    //按钮点击
    EMOActionEventRoomMusicLibrary,             // 音乐库
    EMOActionEventRoomEdit ,                    // 房间修改
    EMOActionEventRoomEditAction,               // 房间修改
    EMOActionEventRoomEditPwd,                  // 房间修改密码
    EMOActionEventRoomEditBackImg,              // 房间修改密码

    EMOActionEventRoomManagerCloseManager,         // 关闭管理菜单

    EMOActionEventRoomManagerClickManager,      //用户管理 管理点击事件

    EMOActionEventRoomManagerClickUser,         // 用户管理用户点击事件
    EMOActionEventRoomManagerClickFJUser,       //  用户管理封禁用户点击事件
    EMOActionEventRoomManagerUserUpdate,       //  用户更新

    EMOActionEventRoomUserBank,       //  用户排行榜
    EMORYActionEventOrderRefresh,   //订单刷新

    EMORYActionEventShopShowNoti,   //商城展示
    EMORYActionEventShopBoxShowNoti,   //背包展示
    
    EMORYActionEventShopAvatarUpdate,   //更换头像框展示
    EMORYActionEventShopNobleUpdate,   //爵位更新展示


    EMOActionEventRoomManager,                  // 房间用户管理
    EMOActionEventRoomShare,                    // 房间分享
    EMOActionEventRoomReport,                    // 房间分享
    EMOActionEventRoomPackUp,                   // 房间收起
    EMOActionEventRoomExit,                     // 退出房间
    EMOActionEventRoomClose,                    // 关闭房间
    EMOActionEventRoomMusicView,                // 音乐面板
    EMOActionEventRoomWheatMic,                 // 排麦面板
    EMOActionEventRoomMore,                     // 更多设置面板
    EMOActionEventRoomMenu,                     // 菜单面板
    EMOActionEventRoomChatList,                 // 聊天列表
    EMOActionEventRoomSendRed,                  // 发红包
    EMOActionEventRoomOpenRed,                  // 打开红包列表
    EMOActionEventRoomGradRed,                  // 抢红包
    EMOActionEventRoomMicAction,                // 麦位点击
    EMOActionEventRoomChatSend,                 // 消息发送
    EMOActionEventRoomChatSendGif,              // 消息发送Gif
    EMOActionEventRoomChatGameGif,              // 游戏消息发送Gif
    EMOActionEventRoomChatATSend,               // 消息发送@消息
    EMOActionEventRoomCollectRoom,              // 收藏房间
    EMOActionEventGroupMessage,                 // group新消息通知
    EMOActionEventRoomScreenClose,              // 公屏开关控制（房主或者管理）
    EMOActionEventRoomWheatType,                // 自由上下麦切换
    EMOActionEventRoomHostSeat,                 // 房主位
    EMOActionEventRoomCharmValue,               // 魅力值统计
    EMOActionEventRoomApplyCount,               // 申请上麦人数变更
    EMOActionEventRoomWelcome,                  // 欢迎用户
    EMOActionEventRoomPeopleViewRefresh,               // 申请上麦和取消 刷新视图
    EMOActionEventRoomApplyWheat,               // 抱上麦位
    EMOActionEventRoomDownApplyWheat,           // 抱下麦位
    EMOActionEventRoomLookUserDetail,           // 查看资料卡
    EMOActionEventRoomLookHostDetail,           // 查看房主资料卡
    EMOActionEventRoomAtUserAction,             // at 用户
    EMOActionEventRoomExceptional,              // 打赏
    EMOActionEventRoomDownWheat,                // 下麦旁听
    EMOActionEventRoomChangeManager,            // 设为主持 / 取消主持
    EMOActionEventRoomKickOut,                  // 踢出房间
    EMOActionEventRoomTopUp,                    // 房间充值
    EMOActionEventChatTopUp,                    // 单聊充值
    EMOActionEventRoomBannerAction,             // banner 点击
    EMOActionEventRoomAnnounceAction,           // 举报个人
    EMOActionEventRoomPlayMusic,                // 播放音乐
    EMOActionEventRoomRemoveMusic,              // 移除音乐
    EMOActionEventRoomCloseMusic,               // 关闭音乐
    EMOActionEventRoomQiangKouLing,             // 抢口令红包
    EMOActionEventRoomKouLingSend,              // 抢口令红包
    EMOActionEventRoomRedClose,                 // 关闭红包
    EMOActionEventRoomRedDetail,                // 红包明细
    EMOActionEventRoomAllMicJoin,               // 红包明细
    EMOActionEventRoomCloseTimer,               // 关闭定时器
    EMOActionEventRoomChangeVolume,             // 改变声音
    EMOActionEventRoomlotteryResult,            // 抽奖结果展示
    EMOActionEventRoomCaiquan,                  // 猜拳

    EMOActionEventRoomHostUpdateActivity,       // 房主全买加群信息更新
    EMOActionEventRoomActivity,                 // 本地用户信息更新
    EMOActionEventRoomHOpenActivity,            // 解锁送礼返回数据

    EMOActionEventDynamicDetailRepor,           // 动态详情举报

    EMOActionEventRoomAgoraRtcVolume,           // 用户音量提示
    EMOActionEventRoomAgoraRtcMusicEnd,         // 本地音乐播放完成提示
    EMOActionEventRoomAgoraConnect,             // 网络断开重连

    EMOActionEventRoomFullMessage,              // 全服消息

   
#pragma mark  融云代理通知
    ///融云代理通知
    EMORYActionEventRoomInit,   //房间初始化
    EMORYActionEventRoomInfoUpdate,   //房间信息修改
    EMORYActionEventRoomClose,   //房间关闭
    EMORYActionEventRoomSeatUpdate,   //房间麦位信息修改
    EMORYActionEventRoomSeatIn,   //房间上麦
    EMORYActionEventRoomSeatOut,   //房间下麦
    EMORYActionEventRoomUserJoin,   //观众进房
    EMORYActionEventRoomUserOut,   //观众退房
    EMORYActionEventRoomUserSpeaking,   //观众麦克风状态变化回调
    EMORYActionEventRoomPickSeat,   //观众被抱上麦的请求
    EMORYActionEventRoomKickSeat,   //自己被抱下麦的通知
    EMORYActionEventRoomSeatDidAccept,   //发送的排麦请求通过
    EMORYActionEventRoomSeatDidReject,   //发送的排麦拒绝
    EMORYActionEventRoomSeatListChange,   //排麦列表发生变化

    EMORYActionEventRoomUserDidKick,   //用户被踢出房间
    EMORYActionEventRoomMessageNoti,   //语聊房内信息

    

};


typedef NS_ENUM(NSInteger, EMOActionOtherEvent) {
    EMOActionEventWechatLogin = 0,         // 微信授权登录
    EMOActionEventNewMessage,              // C2C新消息通知
    EMOActionEventNewNotiMessage,              // 通知新消息通知
    EMOActionEventMessageRead,             // 新消已读通知
    EMOActionEventPayResult,               // 新消已读通知
    EMOActionEventMesasgeBlack,            // 用户被拉黑消息发送失败
    EMOActionEventMesasgeFail,            // 用户被拉黑消息发送失败
    EMOActionEventMesasgeStranger,         // 刷新陌生人消息列表
    
    EMOActionEventMesasgeOrderRefresh,         // 单聊订单刷新

    
    EMOActionEventRoomCreate,              // 创建房间
    EMOActionEventCPAction,                // 进入处CP
    EMOActionEventMusicSwitch,             // 音乐切换
    EMOActionEventDeleteDaynmic,           // 动态删除
    EMOActionEventCommentDaymic,           // 动态评论
    EMOActionEventMusicAddRefresh,           // 新添加音乐后刷新
    
    EMOActionEventFouceOrRefresh,           //关注后刷新打招呼
    EMOActionEventRecordToSearch,           //搜索记录处搜索
    EMOActionEventSearchRecordClear,           //搜索记录清除
    EMOActionEventChatClear,           //未读消息一键清除
    EMOActionEventSuperChatEmoPublicMessage,           //超级群小纸条发布消息
    EMOActionEventSuperChatEmoCheckMessage,           //超级群小纸条查看消息
    EMOActionEventSuperChatEmoReceiverMessage,           //超级群小纸条回复消息
    EMOActionEventSuperChatEmoDeleteMessage,           //超级群小纸条销毁消息
    EMOActionEventSuperChatEmoEndMessage,           //超级群小纸条已有回复消息

    EMOActionEventSwitchTabVC,           //超级群小纸条已有回复消息
    EMOActionEventYuJianReceiver,           //通话消息有回复
    EMOActionEventYuJianStop,           //通话消息停止，暂用于通话中异常退出
    EMOActionEventMessageCancle,           //单聊通话取消
    
    EMOActionEventHomeListChange,  //样式切换

};

typedef NS_ENUM(NSInteger, EMOIMMSGType) {
    
    DEFAULT   = 100,
    TEXT_MSG,                 //聊天消息’’’’’’
    AT_TEXT_MSG,              //@消息’’’’’’
    CUSTOM_FACE_MSG,          //自定义表情’’’’’’
    GIFT,                     //礼物’’’’’’
    GIFTRECORD,                //背包礼物’’’’’’
    ROOM_GIFT,                //房间内送礼’’’’’’
    JOIN_CHAT,                //加入聊天室’’’’’’
    NOTE,                     //房间公告’’’’’’
    UP_TO_MIC,                //上麦’’’’’’
    SWITCH_MIC,               //切换麦位’’’’’’
    DOWN_FROM_MIC,            //下麦’’’’’’
    CLOSE_SCREEN,             //关闭公屏’’’’’’
    LOCK_WHEAT,               //锁麦’’’’’’
    UN_LOCK_WHEAT,            //开麦’’’’’’
    CLOSE_ROOM,               //关闭房间’’’’’’
    KICKING_DOWN_MIC,         //抱下麦’’’’’’
    CLOSE_CHARM,              //关闭魅力值’’’’’’
    OPEN_CHARM,               //开启魅力值’’’’’’
    COUNTDOWN,                //开始倒计时’’’’’’
    CLOSE_COUNTDOWN,          //关闭倒计时’’’’’’
    CLEAR_CHARM,              //清空魅力值’’’’’’
    HOLD_WHEAT,               //抱上麦’’’’’’
    APPLY_ROOM_COUNT,         //申请上麦人数’’’’’’
    WHEAT_TYPE,               //切换麦序模式’’’’’’
    ROOM_EDIT,                //房间信息修改’’’’’’
    WHEAT_MIKE,               //座位麦克风是开启状态 1开启 0关闭’’’’’’
    MANAGER_OPERATE,          //主持操作’’’’’’
    KICK_ROOM,                //踢出房间’’’’’’
    EXIT_ROOM,                //用户离开房间’’’’’’
    USER_SEATURL_UPDATE,             //用户座位框更新’’’’’’

    COLLECT_ROOM,             //收藏房间’’’’’’
    RED_PAKG_EMPTY,           //关闭红包’’’’’’
    ROOM_HEAT_UPDATE,         //更新热度值’’’’’’
    ROOM_LOTTERY,             //好礼帮帮抽’’’’’’
    USER_INFO_UPDATE,         //更新用户信息（等级）’’’’’’
    IM_USER_INFO_UPDATE,      //更新用户信息（等级）’’’’’’
    CUSTOM_GAME_FACE_MSG,     //动画游戏’’’’’’
    MANGHE_GIFT,              //盲盒SVGA    
    
    // 全服
    FULL_SERVICE_SMALL_GIFT,  //全服礼物通知
    FULL_SERVICE_RED_PAKG,    //全服红包通知
    FULL_SERVICE_LOTTERY_NOTICE, // 好礼帮帮抽 （砸蛋）
    FULL_SERVICE_SMALL_VERSION, //版本更新提示
    FULL_SERVICE_ROTOR_NOTICE,   //大转盘的飘屏
    FULL_SERVICE_GASHAPON_NOTICE,   //扭蛋的飘屏
    FULL_MSG_CQ,                   //猜拳
    FULL_MSG_QMCQ,                   //全民猜拳
    FULL_MSG_PARTICIPATE,              //全民猜拳下注

    
    FULL_SERVICE_PROPHESYGUESSING_OPEN, //开奖OPT
    FULL_SERVICE_PROPHESYGUESSING_OPEN_END, //开奖结束opt
    FULL_SERVICE_PROPHESYGUESSING_START, //新得一轮开始OPT
    
    FULL_SERVICE_GASHAPONSENIOR_NOTICE, //高级扭蛋


};

typedef NS_ENUM(NSInteger, EMOIChatCustomType) {
    customDefult   = 100,
    transfer, // 转账
};

typedef NS_ENUM(NSInteger, EMOILiveRoomUserType) {
    
    EMOILiveRoomUser   = 0, // 用户
    EMOILiveRoomEndUser, // 封禁
    EMOILiveRoomManagerUser, // 管理员
};


typedef NS_ENUM(NSInteger, EMOIRoomUserType) {
    
    EMOIRoomAllUser   = 0, // 所有用户
    EMOIRoomManagerUser, // 主持
    EMOIRoomExceptional, // 打赏
    EMOIRoomLog, // 日志
    EMOIRoomIncome, // 收入统计
    EMOIRoomBannedUser, // 封禁

};

typedef NS_ENUM(NSInteger, EMOIDynamicType) {
    
    EMOIDynamicNewType   = 0, // 最新
    EMOIDynamicRecommendedType, // 关注
    EMOIDynamicFocusType, // 推荐
};


typedef enum {
    EMONetWork_Unknown   = 0,  // 未知
    EMONetWork_4G        = 1,  // 4G
    EMONetWork_WIFI      = 2,  // WIFI
    EMONetWork_Reachable       // 出错
}EMONetWorkType;


typedef enum {
    EMOCaiDefult         = 0,  // 未出拳
    EMOCaiDoing          = 1,  // 出拳中
    EMOCaiEnd            = 2,  // 出拳结束
}EMOQuanMinCaiType;


#endif /* EMOEnums_h */
