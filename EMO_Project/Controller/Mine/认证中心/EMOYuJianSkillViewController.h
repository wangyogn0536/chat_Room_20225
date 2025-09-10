//
//  EMOYuJianSkillViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOBaseController.h"

#import "EMOSkillModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOYuJianSkillViewController : EMOBaseController

@property(nonatomic,strong)NSString * titleStr;

@property(nonatomic,strong)EMOSkillModel * model;

@property(nonatomic,assign)BOOL isUpdate;

@end

NS_ASSUME_NONNULL_END
