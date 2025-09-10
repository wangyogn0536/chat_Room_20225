//
//  EMORankListChildVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORankListChildVC : EMOBaseController<JXCategoryListContentViewDelegate>

/** 0财富 1收益  */
@property (nonatomic, assign) NSInteger    index;
@property (nonatomic, assign) NSInteger    type;

- (void)requestRankList;


@end

NS_ASSUME_NONNULL_END
