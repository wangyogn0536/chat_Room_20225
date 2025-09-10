//
//  EMOMineBoxChildViewController.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMineBoxChildViewController : EMOBaseController<JXCategoryListContentViewDelegate>


//分段类型
@property (nonatomic, assign) NSInteger   index;

@end

NS_ASSUME_NONNULL_END
