//
//  EMOUserSKillVIew.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/9/6.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOUserSKillVIewBlock)(EMOSkillModel * model);

@interface EMOUserSKillVIew : EMOBaseView

@property (nonatomic, strong) NSArray  *dataArray;

@property(nonatomic,copy)EMOUserSKillVIewBlock  tapActionBlock;

@end

NS_ASSUME_NONNULL_END
