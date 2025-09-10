//
//  EMOGoOrderBottomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOGoOrderBottomViewBlock)(NSString * opertionStr);

@interface EMOGoOrderBottomView : EMOBaseView

@property(copy,nonatomic)EMOGoOrderBottomViewBlock actionBlock;

@property(nonatomic,strong)EMOSkillModel * model;

@property(nonatomic,strong)NSString *numberStr;

@end

NS_ASSUME_NONNULL_END
