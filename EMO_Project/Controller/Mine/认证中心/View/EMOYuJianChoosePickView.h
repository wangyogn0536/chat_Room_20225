//
//  EMOYuJianChoosePickView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOBaseView.h"

#import "EMOSkillVoiceModel.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOYuJianChoosePickViewBlock)(EMOSkillVoiceModel * selectM);

typedef void(^EMOYuJianChoosePickViewNomalBlock)(NSString * selectStr);

@interface EMOYuJianChoosePickView : EMOSheetAnimationView

@property(nonatomic,copy)EMOYuJianChoosePickViewBlock chooseBlock;

@property(nonatomic,copy)EMOYuJianChoosePickViewNomalBlock chooseTextBlock;

@property(nonatomic,strong)NSArray * listArray;

@property(nonatomic,strong)NSString * titleStr;
@property(nonatomic,strong)NSString * contentStr;

@end

NS_ASSUME_NONNULL_END
