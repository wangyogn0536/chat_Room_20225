//
//  EMOLiveRoomUserRankListVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/3.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserRankListVC : EMOBaseController<JXCategoryListContentViewDelegate>

@property (nonatomic, assign) NSInteger    index;

@property (nonatomic, assign) NSInteger    type;

@end

NS_ASSUME_NONNULL_END
