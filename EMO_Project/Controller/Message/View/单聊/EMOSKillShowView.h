//
//  EMOSKillShowView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOSKillShowViewBlock)(EMOSkillModel * model);

@interface EMOSKillShowView : EMOBaseView

@property (nonatomic, strong) NSArray  *dataArray;

@property(nonatomic,copy)EMOSKillShowViewBlock  tapActionBlock;

@end

NS_ASSUME_NONNULL_END
