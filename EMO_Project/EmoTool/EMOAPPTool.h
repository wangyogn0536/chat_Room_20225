//
//  EMOAPPTool.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOAPPTool : NSObject

+ (instancetype)shared;
/** 网络状况监听  */
@property (nonatomic, assign) EMONetWorkType    networkType;

/** 是否正在进行动图  */
@property (nonatomic, assign) BOOL    isGifAnimation;
/** 游戏 opt  */
@property (nonatomic, copy) NSString   * gameStr;
@property (nonatomic, copy) NSString   * gameTitle;


+ (UIImage *)ageImg:(int)sex;
+ (UIColor *)ageViewColor:(int)sex;

+ (NSString *)chatToUserID:(NSString *)userIdStr;

+ (NSString *)chatUserID:(NSInteger)user_id;
+ (NSString *)chatRoomId:(NSString *)room_id;

+ (NSInteger)peopleVolume;
+ (NSInteger)musicVolume;
+ (BOOL)giftShow;
+ (BOOL)voiceShow;

+ (BOOL)homeListStyle;
+ (void)setHomeListStyle:(BOOL)isShow;

+ (void)setMusicVolume:(NSInteger)musicVolume;
+ (void)setPeopleVolume:(NSInteger)peopleVolume;

+ (void)setGiftEffectShow:(BOOL)isShow;

+ (void)setVoiceEffectShow:(BOOL)isShow;

+ (BOOL)isAggre;
+ (void)setAggrement:(BOOL)isAggre;

+ (void)toWebController:(NSString *)title url:(NSString *)urlStr navi:(BOOL)isShowNav;
+ (void)toRootWebController:(NSString *)title url:(NSString *)urlStr navi:(BOOL)isShowNav Success:(dispatch_block_t)suc;

+ (UIColor *)cid_Name:(NSInteger)cid;
+ (NSString *)cp_aimName:(NSInteger)cp_aim;

// 声鉴卡背景颜色
+ (UIColor *)sound_color:(NSInteger)sex;

+ (void)requestUserInfo;

- (void)systemVersionUpdate;


+ (void)tontroller:(NSString *)title url:(NSString *)urlStr navi:(BOOL)isShowNav;
+ (void)tontroller:(NSString *)title navi:(BOOL)isShowNav Success:(dispatch_block_t)suc;

+ (UIColor *)cid_dkaldkg_Name:(NSInteger)cid;
+ (NSString *)cp_jlkagjg_aimName:(NSInteger)cp_aim;

// 声鉴卡背景颜色
+ (UIColor *)sound_dfasfgdsad_color:(NSInteger)sex;

+ (void)requesInfo;

-(void)playAudioWithPath:(NSString *)pathName type:(NSString *)type;
-(void)endPlayVoice;

- (void)spdate;

@end

NS_ASSUME_NONNULL_END
