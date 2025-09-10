//
//  EMOEmoReceiveViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/11.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOEmoReceiveViewController : EMOBaseController

@property(nonatomic,strong)NSString * noteSendTime;

@property(nonatomic,strong)NSString * noteIdStr;

@property(nonatomic,strong)NSString * userIdStr;
@property(nonatomic,strong)NSString * userAvatarStr;

@property(nonatomic,strong)NSString * contentStr;

@end

NS_ASSUME_NONNULL_END
