//
//  EMOLiveUserListChildView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN


@interface EMOLiveUserListChildView : EMOBaseController<JXCategoryListContentViewDelegate>

@property (nonatomic, copy) void(^checkuserCallBack) (void);


@end

NS_ASSUME_NONNULL_END
