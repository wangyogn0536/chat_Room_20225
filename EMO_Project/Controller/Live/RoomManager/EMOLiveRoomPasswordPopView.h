//
//  EMOLiveRoomPasswordPopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomPasswordPopView : EMOSheetAnimationView

@property (nonatomic, copy) void(^passwordCallBack) (NSString   *pwdStr);

- (instancetype)initWithFrame:(CGRect)frame edit:(BOOL)isEdit;

@property(nonatomic,strong)EMORoomModel * roomDetailModel;

@end

NS_ASSUME_NONNULL_END
