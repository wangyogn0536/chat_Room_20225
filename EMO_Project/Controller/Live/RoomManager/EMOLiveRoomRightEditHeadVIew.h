//
//  EMOLiveRoomRightEditHeadVIew.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOLiveRoomRightEditHeadVIewBlock)(NSString * titleStr);
@interface EMOLiveRoomRightEditHeadVIew : EMOBaseView

@property(nonatomic,copy)EMOLiveRoomRightEditHeadVIewBlock actionTapBlock;
@end

NS_ASSUME_NONNULL_END
