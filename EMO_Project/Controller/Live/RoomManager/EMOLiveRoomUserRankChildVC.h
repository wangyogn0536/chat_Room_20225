//
//  EMOLiveRoomUserRankChildVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/3.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserRankChildVC : EMOBaseController<JXCategoryListContentViewDelegate>

@property (nonatomic, assign) NSInteger    index;
@property (nonatomic, strong) NSString *   roomId;

@end

NS_ASSUME_NONNULL_END
