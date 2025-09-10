//
//  EMOEmoAlertPopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

typedef NS_ENUM(NSInteger, EMOEmoAlertPopViewType) {
    EMOEmoAlertPopViewType_Receive = 0, ///用户收到回复
    EMOEmoAlertPopViewType_Cancle = 1,   ///回复时被销毁
    EMOEmoAlertPopViewType_Back = 2,   ///用户退出提示
    EMOEmoAlertPopViewType_Fail = 3,   ///回复已有聊天对象
    EMOEmoAlertPopViewType_TimeOut = 4,   ///超时
};

typedef void(^EMOEmoAlertPopViewBlock)(NSInteger index);

@interface EMOEmoAlertPopView : EMOSheetAnimationView

@property(nonatomic,copy)EMOEmoAlertPopViewBlock actionBlock;


-(instancetype)initWithFrame:(CGRect)frame withStatesType:(EMOEmoAlertPopViewType)type;
@end

NS_ASSUME_NONNULL_END
