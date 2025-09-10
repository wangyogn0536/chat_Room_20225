//
//  EMOWebController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOWebControllerBlock)(void);

@interface EMOWebController : EMOBaseController

@property(nonatomic,copy)NSString *urlStr;
@property(nonatomic,copy)NSString *urlTitle;
/** 是否显示导航栏  */
@property (nonatomic, assign) BOOL    isShowNav;

@property (nonatomic, copy) EMOWebControllerBlock   sucess;

@end

NS_ASSUME_NONNULL_END
