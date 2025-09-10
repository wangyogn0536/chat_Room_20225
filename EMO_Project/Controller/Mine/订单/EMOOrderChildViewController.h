//
//  EMOOrderChildViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOOrderChildViewController : EMOBaseController<JXCategoryListContentViewDelegate>

@property(nonatomic,assign)NSInteger vcType;

@property(nonatomic,assign)NSInteger status;

@end

NS_ASSUME_NONNULL_END
