//
//  EMOSKillSettingChoosePopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOSheetAnimationView.h"

typedef void(^EMOSKillSettingChoosePopViewBlock)(EMOBaseModel *model,NSString * titleStr);

NS_ASSUME_NONNULL_BEGIN

@interface EMOSKillSettingChoosePopView : EMOSheetAnimationView

@property(nonatomic,strong)EMOSkillModel *model;

@property(nonatomic,assign)BOOL isYuJian;

@property(copy,nonatomic)EMOSKillSettingChoosePopViewBlock actionBlock;

@end

NS_ASSUME_NONNULL_END
