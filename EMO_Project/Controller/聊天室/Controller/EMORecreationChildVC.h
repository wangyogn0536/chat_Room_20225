//
//  EMORecreationChildVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORecreationChildVC : EMOBaseController<JXCategoryListContentViewDelegate>

@property (nonatomic, strong) EMOHomeChannelModel   * model;

@end

NS_ASSUME_NONNULL_END
