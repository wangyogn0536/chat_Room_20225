//
//  EMOGoOrderViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGoOrderViewController : EMOBaseController

@property(nonatomic,strong)NSString * userIdStr;

@property(nonatomic,assign)BOOL IsNeedToTalk;

@property(nonatomic,strong)EMOSkillModel * model;

@end

NS_ASSUME_NONNULL_END
