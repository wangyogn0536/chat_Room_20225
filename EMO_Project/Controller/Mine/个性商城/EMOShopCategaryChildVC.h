//
//  EMOShopCategaryChildVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/5.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOShopCategaryChildVC : EMOBaseController<JXCategoryListContentViewDelegate>

///装饰类型
@property (nonatomic, assign) NSInteger   type;
//分段类型
@property (nonatomic, assign) NSInteger   index;

@end

NS_ASSUME_NONNULL_END
