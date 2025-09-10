//
//  EMOSkillAuthStatusView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOBaseView.h"

@class EMOSkillModel;

NS_ASSUME_NONNULL_BEGIN

@interface EMOSkillAuthStatusView : EMOBaseView

/// 0 提交。1进行中 2 结果
-(void)changeStatus:(EMOSkillModel *)model;

@end

NS_ASSUME_NONNULL_END
