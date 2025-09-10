//
//  EMOStatics.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#ifndef EMOStatics_h
#define EMOStatics_h


#define kATFormat  @"@%@ "
#define kATRegular @"@[\\u4e00-\\u9fa5\\w\\-\\_]+ "

#define TUIKit_Voice_Path [NSHomeDirectory() stringByAppendingString:@"/Documents/imsdk_data/voice/"]


#define EMOClassNameNotifi(cls)            [@"_notify_event_class_" stringByAppendingString:NSStringFromClass(cls)]
#define EMO_NOTIFICATION_OBJ(cls,e,dic)    [EMOObjectTool EMOPostNotificationClass:cls event:e param:dic]

#define HUD(_string_)                  [[EMOHUDManager shareInstance] showMessageCenter:_string_]

#define USER                   [EMOAccountModel shareUser]

// 聊天图片缩约图最大高度
#define kChatPicThumbMaxHeight 195.f
// 聊天图片缩约图最大宽度
#define kChatPicThumbMaxWidth 120.f

/**  表情存储  */
static NSString * const EMO_EMOJI = @"EMO_emoji";

/**  个人信息  */
static NSString * const EMO_USERINFO = @"user_info";
/*  头像占位图  */
static NSString * const EMO_Defult_Avatar = @"EMO_logo_1";
/*  图片占位图  */
static NSString * const EMO_Defult_Place = @" ";
/**  闪屏页图片存储位置  */
static NSString * const EMO_Screen_Image = @"screen_image";
/**  闪屏页 url 地址  */
static NSString * const EMO_Screen_Url = @"screen_url";
/**  闪屏页 title  */
static NSString * const EMO_Screen_Title = @"screen_title";
/**  礼物砸蛋数据缓存  */
static NSString * const EMO_Rotary_Data = @"rotary_data";

/**  礼物特效是否展示  */
static NSString * const EMO_Gift_Show = @"gift_show";
/**  特效声音是否展示  */
static NSString * const EMO_Voice_Show = @"voice_show";

/**  首页样式  */
static NSString * const EMO_HomeList_Style = @"homelist_Style";

/**  音乐播放声音  */
static NSString * const EMO_Music_Voice = @"music_voice";
/**  人声播放声音  */
static NSString * const EMO_People_Voice = @"people_voice";

/**  是否同意协议  */
static NSString * const EMO_Aggre = @"EMO_aggre";
/**  盲盒说明  */
static NSString * const EMO_MangHe_Rule = @"manghe_rule";

/**  banner 数据  */
static NSString * const EMO_Banner_Data = @"banner_data";

/// App-Api-Version
static NSString * const api_version = @"App-Api-Version";

//TODO: third

/*  声网语音SDK  */
static NSString * const EMO_Agora_APPID = @"b44c3cef0ded4aec853f75ec1918234d";

/*  link  */
static NSString * const Link =             @"https://8a4f1345111b5ed66b4b261cee297de9.share2dlink.com/ ";
/**  qq link  */
static NSString * const QQ_Link = @"https://56ab52baebeadf27715b8955178d9de6.share2dlink.com/qq_conn/102016422";

/*  微信 APPID  */
static NSString * const Wechat_Appid =     @"wxbac5add6752a7256";
/*  微信 AppSecret  */
static NSString * const Wechat_AppSecret = @"9d49434d33e136a39d1f6c4da5b1fb57";

/**  qq appid  */
static NSString * const QQ_Appid  =        @"102016422";
static NSString * const QQ_AppKey =        @"qb9UcYIp8D4h5MPD";



//TODO: ali oss
static NSString * const EMO_Default_Upload_Url = @"http://im-file-oss.xuanliwanxia.com";
static NSString * const EMO_Bucket =             @"fuxingvoice";
static NSString * const EMO_Object =             @"im";

/**  bugly appid  */
static NSString * const EMO_Bugly_Appid = @"b866aeec3f";

/**  贵族说明  */
static NSString * const EMO_guizu = @"/guizu.html";
/**  充值协议  */
static NSString * const EMO_protocal = @"/EMOchongzhixieyi.html";
/**  用户协议  */
static NSString * const EMO_Agreement = @"/EMOyonghuxieyi.html";
/**  隐私协议  */
static NSString * const EMO_Privacy = @"/EMOyingsixieyi.html";
/**  帮助  */
static NSString * const EMO_Help = @"/Emowodebangzhu.html";
/**  开播协议  */
static NSString * const EMO_SKILL = @"/Emopeiwankaiboxieyi.html";


#endif /* EMOStatics_h */
