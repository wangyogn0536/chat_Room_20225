//
//  EMOLiveRoomUserManagerPopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserManagerPopView : EMOSheetAnimationView

- (instancetype)initWithFrame:(CGRect)frame userModel:(EMOUserInfo *)model;
@end

NS_ASSUME_NONNULL_END
