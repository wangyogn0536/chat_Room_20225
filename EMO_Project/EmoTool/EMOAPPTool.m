//
//  EMOAPPTool.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/22.
//

#import "EMOAPPTool.h"
#import "EMOWebController.h"
#import "EMOVersionUpdateView.h"
#import <AVFoundation/AVFoundation.h>

@interface EMOAPPTool ()

/** <#statements#>  */
@property (nonatomic, strong) EMOVersionUpdateView   * updateView;
@property (nonatomic, strong) AVAudioPlayer *smsPlayer;

@property (nonatomic, strong) AVAudioPlayer *voicePlayer;

@end

@implementation EMOAPPTool

+ (instancetype)shared
{
    static EMOAPPTool * instance = nil;
    static dispatch_once_t onceToken ;
    dispatch_once(&onceToken, ^{
        instance = [[EMOAPPTool alloc] init];
    }) ;
    return instance ;
}

- (EMOVersionUpdateView *)updateView{
    if (!_updateView) {
        _updateView = [[EMOVersionUpdateView alloc] initWithFrame:FRAME((KSCREEN_W-320)/2, (KSCREEN_H - 497)/2, 320, 497)];
    }
    return _updateView;
}

+ (UIImage *)ageImg:(int)sex{
    if (sex == 1) {
        return IMAGE(@"EMO_boy_img_3");
    }
    return IMAGE(@"EMO_girl_img_3");
}

+ (UIColor *)ageViewColor:(int)sex{
    if (sex == 1) {
        return FCOLOR(@"#7E4EF0");
    }
    return FCOLOR(@"#FF667B");
}

+ (NSString *)chatToUserID:(NSString *)userIdStr
{
    EMOIMSDKModel * model = USER.info.im_info;
    NSString *userId = [userIdStr substringFromIndex:model.prefix.length];
    return userId;
}

+ (NSString *)chatUserID:(NSInteger)user_id{
    
    return FORMAT(@"%@%zd",USER.info.im_info.prefix,user_id);
    
}
+ (NSString *)chatRoomId:(NSString *)room_id{
    
    return FORMAT(@"%@%@",USER.info.im_info.prefix,room_id);
    
}



+ (NSInteger)peopleVolume {
    return [[USERDEFAULTS objectForKey:EMO_People_Voice] integerValue];
}

+ (NSInteger)musicVolume {
    return [[USERDEFAULTS objectForKey:EMO_Music_Voice] integerValue];
}

+ (BOOL)giftShow {
    return [USERDEFAULTS boolForKey:EMO_Gift_Show];;
}
+ (BOOL)voiceShow {
    return [USERDEFAULTS boolForKey:EMO_Voice_Show];;
}

+ (BOOL)homeListStyle
{
    return [USERDEFAULTS boolForKey:EMO_HomeList_Style];;
}
+ (void)setHomeListStyle:(BOOL)isShow
{
    [USERDEFAULTS setBool:isShow forKey:EMO_HomeList_Style];
    [USERDEFAULTS synchronize];
}


+ (void)setMusicVolume:(NSInteger)musicVolume {
    [USERDEFAULTS setObject:@(musicVolume) forKey:EMO_Music_Voice];
    [USERDEFAULTS synchronize];
    [[RCRTCAudioMixer sharedInstance] setMixingVolume:musicVolume];
    [[RCRTCAudioMixer sharedInstance] setPlayingVolume:musicVolume];
//    [EMOAgoraRtcManager.shared adjustAudioMixingVolume:musicVolume];
}

+ (void)setPeopleVolume:(NSInteger)peopleVolume {
    [USERDEFAULTS setObject:@(peopleVolume) forKey:EMO_People_Voice];
    [USERDEFAULTS synchronize];
    
    [RCRTCEngine sharedInstance].defaultAudioStream.recordingVolume=peopleVolume;
//    [EMOAgoraRtcManager.shared adjustSignalRecordVolume:peopleVolume];
}

+ (void)setGiftEffectShow:(BOOL)isShow {
    
    [USERDEFAULTS setBool:isShow forKey:EMO_Gift_Show];
    [USERDEFAULTS synchronize];
    
}
+ (void)setVoiceEffectShow:(BOOL)isShow
{
    [USERDEFAULTS setBool:isShow forKey:EMO_Voice_Show];
    [USERDEFAULTS synchronize];
}

+ (BOOL)isAggre{
    
    if (![USERDEFAULTS objectForKey:EMO_Aggre]) {
        return NO;
    }
    return [[USERDEFAULTS objectForKey:EMO_Aggre] boolValue];

}

+ (void)setAggrement:(BOOL)isAggre {
    
    [USERDEFAULTS setObject:@(isAggre) forKey:EMO_Aggre];
    [USERDEFAULTS synchronize];
    
}
+ (void)toWebController:(NSString *)title url:(NSString *)urlStr navi:(BOOL)isShowNav{
    
    EMOWebController *webVC = EMOWebController.new;
    webVC.urlTitle = title;
    webVC.urlStr   = urlStr;
    webVC.isShowNav= isShowNav;
    webVC.hidesBottomBarWhenPushed = YES;
    [EMOCommenMethods.currentVC.navigationController pushViewController:webVC animated:YES];
    
}
+ (void)toRootWebController:(NSString *)title url:(NSString *)urlStr navi:(BOOL)isShowNav Success:(dispatch_block_t)suc
{
    EMOWebController *webVC = EMOWebController.new;
    webVC.urlTitle = title;
    webVC.urlStr   = urlStr;
    webVC.isShowNav= isShowNav;
    webVC.sucess = ^{
        suc();
    };
    webVC.hidesBottomBarWhenPushed = YES;
    [EMOCommenMethods.currentVC.navigationController pushViewController:webVC animated:YES];
    
}


+ (UIColor *)cid_Name:(NSInteger)cid{
    
    if (cid == 1) {
        return FCOLOR(@"#FFC15C");
    }else if (cid == 2){
        return FCOLOR(@"#9645EE");
    }else if (cid == 3){
        return FCOLOR(@"#83E3B2");
    }else if (cid == 4){
        return FCOLOR(@"#F967B3");
    }
    return FCOLOR(@"#F967B3");
    
}

+ (NSString *)cp_aimName:(NSInteger)cp_aim{
    
    if (cp_aim == 1) {
        return @"交友处CP";
    }else if (cp_aim == 3){
        return @"扩列找伙伴";
    }else if (cp_aim == 2){
        return @"开黑找朋友";
    }
    
    return @"";
    
}


+ (UIColor *)sound_color:(NSInteger)sex{
    
    if (sex == 1) {
        return FCOLOR(@"#FFBD81");
    }
    
    return FCOLOR(@"#BCBBF5");
    
}

+ (void)requestUserInfo{
    
    [EMONetWork emo_get:api_user_info param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            EMOUserInfoModel *infoModel = [EMOUserInfoModel mj_objectWithKeyValues:response.data];
            
            if (infoModel) {
                USER.info.avatar   = infoModel.avatar;
                USER.info.nickname = infoModel.nickname;
                USER.info.sex      = infoModel.sex;
                USER.info.noble_img = infoModel.noble_img;
                USER.info.medal_url = infoModel.medal_url;
                USER.info.transfer_status=infoModel.transfer_status;
            }

            [EMOAccountModel saveUerInfo:[USER.info mj_keyValues]];
            
        }
    }];
    
}

- (void)systemVersionUpdate{
    WS(weakSelf);
    [EMONetWork emo_get:api_system_version param:@{@"type":@"1"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSDictionary * dic = response.data;
            
            if (dic.count < 3) {
                return;
            }
            
            NSInteger version = [dic[@"code"] integerValue];//版本号
            NSString * content = dic[@"content"];//更新说明
            NSString * download_url = dic[@"download_url"];
            BOOL status = [dic[@"is_compel"] boolValue]; //是否强更0：否，1：是
            NSInteger currentVersion = [[[NSBundle mainBundle].infoDictionary[@"CFBundleShortVersionString"] stringByReplacingOccurrencesOfString:@"." withString:@""] integerValue];

            if (version > currentVersion)//线上版本大于本地版本
            {
                [weakSelf updateVersion:content status:status path:download_url];
            }
            
        }
    }];
    
}

- (void)updateVersion:(NSString *)str status:(BOOL)status path:(NSString *)path{
    
    [self.updateView updateDetail:str url:path status:status];
    
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    [self.updateView showInView:window];

    
}

+ (void)tontroller:(NSString *)title url:(NSString *)urlStr navi:(BOOL)isShowNav
{
    
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    
}
+ (void)tontroller:(NSString *)title navi:(BOOL)isShowNav Success:(dispatch_block_t)suc
{
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
}

+ (UIColor *)cid_dkaldkg_Name:(NSInteger)cid
{
    return WhiteColor;
}
+ (NSString *)cp_jlkagjg_aimName:(NSInteger)cp_aim
{
    return @"ak";
}

// 声鉴卡背景颜色
+ (UIColor *)sound_dfasfgdsad_color:(NSInteger)sex
{
    return WhiteColor;
}

+ (void)requesInfo
{
    [EMONetWork emo_get:api_system_version param:@{@"type":@"1"} succ:^(EMOResponse * _Nonnull response) {
    }];
}

- (AVAudioPlayer *)smsPlayer
{
    if (!_smsPlayer) {
        NSString *path = [[NSBundle mainBundle]pathForResource:@"sms-received" ofType:@"caf"];
        NSURL *url = [NSURL fileURLWithPath:path];
        _smsPlayer = [[AVAudioPlayer alloc]initWithContentsOfURL:url error:nil];
        // 设置播放属性
        _smsPlayer.numberOfLoops = 0; // 不循环
        [_smsPlayer prepareToPlay]; // 准备播放，加载音频文件到缓存
    }
    return _smsPlayer;
}


-(void)playAudioWithPath:(NSString *)pathName type:(NSString *)type
{
    
    NSString *path = [[NSBundle mainBundle]pathForResource:pathName ofType:type];
    NSURL *url = [NSURL fileURLWithPath:path];
    _voicePlayer = [[AVAudioPlayer alloc]initWithContentsOfURL:url error:nil];
    // 设置播放属性
    _voicePlayer.numberOfLoops = 0; // 不循环
    [_voicePlayer prepareToPlay]; // 准备播放，加载音频文件到缓存
    [_voicePlayer play];
}
-(void)endPlayVoice
{
    [_voicePlayer stop];
}

- (void)spdate{
//    [self.updateView updateDetail:str url:path status:status];

}

@end
