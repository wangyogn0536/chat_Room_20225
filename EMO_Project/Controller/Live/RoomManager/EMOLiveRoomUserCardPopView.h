//
//  EMOLiveRoomUserCardPopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserCardPopView : EMOSheetAnimationView

- (instancetype)initWithFrame:(CGRect)frame UserModel:(EMOUserInfoModel *)model MineModel:(EMOUserInfo *)mineModel;
@end

NS_ASSUME_NONNULL_END
