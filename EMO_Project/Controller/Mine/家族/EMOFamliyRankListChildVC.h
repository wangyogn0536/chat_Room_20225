//
//  EMOFamliyRankListChildVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOFamliyRankListChildVC : EMOBaseController<JXCategoryListContentViewDelegate>

@property (nonatomic, assign) NSInteger    guild_id;

@property (nonatomic, assign) NSInteger    type;

- (void)requestRankList;


@end

NS_ASSUME_NONNULL_END
