//
//  EMORoomNaviView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomNaviView : EMOBaseView

@property (nonatomic, strong, readonly) UIImageView   * avatarView;


- (void)bindHostUserInfo:(EMOUserInfo *)hostInfo room:(EMORoomModel *)roomInfo user:(EMOUserInfo *)userInfo;

// 收藏房间
- (void)collectRoomNotification;

// 更新热度值
- (void)updateHeatValue:(NSInteger)heat;

- (void)updatePeopleList:(NSArray *)peopleArray;


@end

NS_ASSUME_NONNULL_END
