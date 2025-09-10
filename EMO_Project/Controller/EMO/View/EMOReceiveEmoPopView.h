//
//  EMOReceiveEmoPopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOReceiveEmoPopViewBlock)(void);

typedef void(^EMOReceiveEmoPopViewEndBlock)(NSInteger userId);

@interface EMOReceiveEmoPopView : EMOBaseView

@property(nonatomic,copy)EMOReceiveEmoPopViewBlock backBlock;
///异常退出
@property(nonatomic,copy)EMOReceiveEmoPopViewEndBlock endBlock;

@property(nonatomic,strong)NSString * noteSendTime;

@property(nonatomic,strong)NSString * noteIdStr;

@property(nonatomic,strong)NSString * contentStr;

@property(nonatomic,strong)NSString * userIdStr;

@property(nonatomic,strong)NSString * avatarStr;

@end

NS_ASSUME_NONNULL_END
