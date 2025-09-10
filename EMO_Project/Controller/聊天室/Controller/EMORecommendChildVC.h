//
//  EMORecommendChildVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMOBaseController.h"

#import <GKPageScrollView/GKPageScrollView.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMORecommendChildVC : EMOBaseController<GKPageListViewDelegate>

@property (nonatomic, assign) NSInteger   type;

@property (nonatomic, strong) EMOHomeChannelModel   * model;

@end

NS_ASSUME_NONNULL_END
