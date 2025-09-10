//
//  EMOConst.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#ifndef EMOConst_h
#define EMOConst_h


// 1.日志输出宏定义
#ifdef DEBUG
// 调试状态
#define NSLog(FORMAT, ...) fprintf(stderr, "%s:%d\t%s\n", [[[NSString stringWithUTF8String: __FILE__] lastPathComponent] UTF8String], __LINE__, [[NSString stringWithFormat: FORMAT, ## __VA_ARGS__] UTF8String]);
#else
// 发布状态
#define NSLog(...) nil;

#endif

/**
 *  快速配置 imageName
 */
#define IMAGE(_image_)               [UIImage imageNamed:_image_]

#define DEFAULT_USER_HEADIMG               [UIImage imageNamed:@"EMO_logo_1"]

#define DEFAULT_USERHEAD               @"EMO_logo_1"

#define DEFAULT_FAILIMGCOVER             @"mine_userdefault"

/**
 *  快速设置 point
 */
#define POINT(_X_,_Y_)               CGPointMake(_X_, _Y_)
/**
 *  快速设置 FRAME
 */
#define FRAME(_X_,_Y_,_W_,_H_)       CGRectMake(_X_, _Y_, _W_, _H_)
/**
 *  快速设置 size
 */
#define SIZE(_W_,_H_)                CGSizeMake(_W_, _H_)
/**
 *  快速设置 bounds
 */
#define BOUNDS(_X_,_Y_,_W_,_H_)      CGRectMake(0, 0, _W_, _H_)
/**
 *  快速设置 range
 */
#define RANGE(_location_,_length_)   NSMakeRange(_location_,_length_)

// 常用尺寸
#define KSCREEN_H                     ([[UIScreen mainScreen] bounds].size.height)
#define KSCREEN_W                     ([[UIScreen mainScreen] bounds].size.width)
#define KSCREEN_SIZE                  ([[UIScreen mainScreen] bounds].size)

#define LINE_H             (1.f/[UIScreen mainScreen].scale)

//根据ip6的屏幕来拉伸
#define Iphone6ScaleWidth KSCREEN_W/375.0
#define Iphone6ScaleHeight KSCREEN_H/667.0

//代码适配宽度和高度间距
#define kScale_Width(value)   Iphone6ScaleWidth* value
#define kScale_Height(value)  Iphone6ScaleHeight * value


//版本号
#define APP_VERSION  [[[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleShortVersionString"]

// 重启使用 保存至"钥匙串"(Keychain)
#define kIdentifier [[UIDevice currentDevice].identifierForVendor UUIDString]

//判断是否是ipad
#define isPad              ([[UIDevice currentDevice] userInterfaceIdiom] == UIUserInterfaceIdiomPad)

//判断iPhone5系列
#define iPhone_5           ([UIScreen instancesRespondToSelector:@selector(currentMode)] ? CGSizeEqualToSize(CGSizeMake(640, 1136), [[UIScreen mainScreen] currentMode].size) && !isPad : NO)

//判断iPhone6 6s 7系列
#define iPhone_6           ([UIScreen instancesRespondToSelector:@selector(currentMode)] ? CGSizeEqualToSize(CGSizeMake(750, 1334), [[UIScreen mainScreen] currentMode].size) && !isPad : NO)

//判断iPhone6p 6sp 7p系列
#define iPhone_6P          ([UIScreen instancesRespondToSelector:@selector(currentMode)] ? CGSizeEqualToSize(CGSizeMake(1242, 2208), [[UIScreen mainScreen] currentMode].size) && !isPad : NO)

#define isiPhone           (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone)

//判断 齐刘海系列
#define iPhoneX            kStatusBarHeight>20.0f && isiPhone

#define ZL_IOS7  ([EMOCheckTool iPhoneDeviceVersion:7.0])
#define ZL_IOS8  ([EMOCheckTool iPhoneDeviceVersion:8.0])
#define ZL_IOS9  ([EMOCheckTool iPhoneDeviceVersion:9.0])
#define ZL_IOS10 ([EMOCheckTool iPhoneDeviceVersion:10.0])
#define ZL_IOS11 ([EMOCheckTool iPhoneDeviceVersion:11.0])
#define ZL_IOS12 ([EMOCheckTool iPhoneDeviceVersion:12.0])
#define ZL_IOS13 ([EMOCheckTool iPhoneDeviceVersion:13.0])
#define ZL_IOS14 ([EMOCheckTool iPhoneDeviceVersion:14.0])
#define ZL_IOS15 ([EMOCheckTool iPhoneDeviceVersion:15.0])

#define kStatusBarHeight   ([UIApplication sharedApplication].windows.firstObject).windowScene.statusBarManager.statusBarFrame.size.height

//导航栏高
#define kNavHeight         (kStatusBarHeight + 44.0)

//tabBar高
#define kTabBarHeight      ( kStatusBarHeight>20.0? 83.0:49.0 )


//tabBar底边 高
#define kTabBottomHeight   ( kStatusBarHeight>20.0? 34.0:0)

#define AdjustsScrollViewInsetNever(controller,view) if(@available(iOS 11.0, *)) {view.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;} else if([controller isKindOfClass:[UIViewController class]]) {controller.automaticallyAdjustsScrollViewInsets = false;}

#define WeakSelf                       __weak typeof(self) weakSelf = self;
#define StrongSelf                     __strong typeof(self) self = weakSelf;

//发送通知
#define POST_NOTIFICATATION(_name_)    [[NSNotificationCenter defaultCenter] postNotificationName:_name_ object:nil];
//移除通知
#define REMOVE_NOTIFICATATION(_name_)  [[NSNotificationCenter defaultCenter] removeObserver:self name:_name_ object:nil];
//通知中心 （单例对象）
#define NOTIFICATIONCENTER             [NSNotificationCenter defaultCenter]
//user存储
#define USERDEFAULTS                   [NSUserDefaults standardUserDefaults]
///十六进制颜色
#define FCOLOR(_string_)              [UIColor colorWithHexString:_string_]
//rgb带透明度色值
#define RGBS(rgbValue,A)                   ([UIColor colorWithRed:((float)((rgbValue & 0xFF0000) >> 16))/255.0 \
green:((float)((rgbValue & 0xFF00) >> 8))/255.0 \
blue:((float)(rgbValue & 0xFF))/255.0 \
alpha:A])
///
#define URL(_url_)                     [NSURL URLWithString:_url_]

#define IntToString(integer)           [NSString stringWithFormat:@"%zd",integer]

#define FORMAT(s, ...)                 [NSString stringWithFormat:s, ##__VA_ARGS__]

/*! @brief *
 *  字符串为空时返回@""
 */
#define KIFISNULL(string)  KStringIsNull(string)?@"":string
#define KIFISNULLORZERO(string)  KStringIsNullOrZero(string)?@"":string

/*! @brief *
 *  字符串为空时返回@"0"
 */
#define KIFISNULLRTZERO(string)  KStringIsNull(string)?@"0":string

/*! @brief *
 *  返回字符串范围
 */
#define KStringRange(string) [EMOStringUitil stringRange:string]

/*! @brief *
 *  字符串是否为空
 */
#define KStringIsNull(string) [EMOStringUitil stringIsNull:string]

/*! @brief *
 *  字符串是否为空 新增 包含 0
 */
#define KStringIsNullOrZero(string) [EMOStringUitil stringIsNullOrZero:string]

/*! @brief *
 *  字符串转NSInteger
 */
#define KStringToInt(string) [EMOStringUitil stringToInt:string]

/*! @brief *
 *  字符串转CGFloat
 */
#define KStringToFloat(string) [EMOStringUitil stringToFloat:string]

/*! @brief *
 *  字符串转double
 */
#define KStringToDouble(string) [EMOStringUitil stringToDouble:string]

/*! @brief *
 *  字符串转Bool
 */
#define KStringToBool(string) [EMOStringUitil stringToBool:string]

/*! @brief *
 *  int转字符串
 */
#define KStringFromInt(int) [EMOStringUitil intToString:int]

/*! @brief *
 *  float转字符串
 */
#define KStringFromFloat(float) [EMOStringUitil floatToString:float]

/*! @brief *
 *  double转字符串
 */
#define KStringFromDouble(double) [EMOStringUitil doubleToString:double]

/*! @brief *
 *  bool转字符串
 */
#define KStringFromBool(bool) [EMOStringUitil boolToString:bool]


//检查对象是否为空
#define CheckObjectNull(object) [EMOCheckTool isNullObject:object]

//检查一个valueObj,keyObj对象是否有一个是空的
#define CheckKeyValueHasNull(keyObj,valueObj) [EMOCheckTool checkValue:valueObj key:keyObj]

//检查dic是否是空的 yes 为空。no 不为空
#define CheckDictNull(object) [EMOCheckTool dictIsNull:object]

//检查数组是否是空的 yes 为空。no 不为空
#define CheckArrayNull(object) [EMOCheckTool arrayIsNull:object]

//防止block里引用self造成循环引用
#define WS(weakSelf)  __weak __typeof(&*self)weakSelf = self;

/**
 *  快速设置 PingFang
 */
#define PFSCMedium(_SIZE_)        [UIFont fontWithMedium_size:_SIZE_]
#define PFSCRegular(_SIZE_)       [UIFont fontWithRegular_size:_SIZE_]
#define PFSCBold(_SIZE_)          [UIFont fontWithSemibold_size:_SIZE_]
#define PFSCLight(_SIZE_)         [UIFont fontWithLight_size:_SIZE_]

#define RootVC                 [([UIApplication sharedApplication].windows.firstObject) rootViewController]


//全局颜色
#define KBlackColorDisable UIColorFromHex(0xc1c1c1)
#define KBlackColorSeparationLine UIColorFromHex(0xe1e1e1)

#define KBlackColorDarkMore UIColorFromHex(0x222222)
#define KBlackColorDarkBit UIColorFromHex(0x333333)
#define KBlackColorDark UIColorFromHex(0x444444)
#define KBlackColorLight UIColorFromHex(0x666666)
#define KBlackColorTint UIColorFromHex(0x999999)
#define KBlackColorLine UIColorFromHex(0xf0f0f0)

//默认页面背景色

#define KThemeRedColor UIColorFromHex(0xF94F50)
#define KThemeOrangeColor UIColorFromHex(0xff5b41)


#define KBackgroundColor UIColorFromHex(0xF5F5F9)

#define BlueColorDark UIColorFromHex(0x1B7BDF)
#define BlueColor UIColorFromHex(0x4A90E2)
#define WhiteColor UIColorFromHex(0xffffff)
#define RedColor UIColorFromHex(0xe62d2d)
#define YelloColor UIColorFromHex(0xF5A623)
#define GreenColor UIColorFromHex(0xc5e0fd)

#define MoneyColor UIColorFromHex(0xFF7701)
//颜色
#define KClearColor [UIColor clearColor]

#define KGrayColor  UIColorFromHex(0xf0f0f0)

#define KGray2Color [UIColor lightGrayColor]

//主题色
#define KMainColor UIColorFromHex(0x4DE4B6)

//f导航字体颜色
#define KNavBgFontColor UIColorFromHex(0x0E254D)

//分割线颜色
#define KLineColor  UIColorFromHex(0xf0f0f0)

#define UIColorFromHex(s) ([UIColor colorWithRed:((float)((s & 0xFF0000) >> 16))/255.0 green:((float)((s & 0xFF00) >> 8))/255.0 blue:((float)(s & 0xFF))/255.0 alpha:1.0])
#define UIColorFromHexAlpha(s, a) ([UIColor colorWithRed:((float)((s & 0xFF0000) >> 16))/255.0 green:((float)((s & 0xFF00) >> 8))/255.0 blue:((float)(s & 0xFF))/255.0 alpha:a])
#pragma mark ==========视图圆角==========

// 给UIView添加圆角
#define ViewCornerRadius(view, radius) \
do { \
    view.layer.cornerRadius = radius; \
    view.layer.masksToBounds = YES; \
} while (0)

#endif /* EMOConst_h */
