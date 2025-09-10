//
//  EMOPartTopRoomHeadView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/8.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOPartTopRoomHeadViewBlock)(EMOHomeRoomModel * model);

@interface EMOPartTopRoomHeadView : EMOBaseView

@property (nonatomic, copy) EMOPartTopRoomHeadViewBlock  roomActionBlock;

@property (nonatomic, strong) NSArray  *dataArray;

@end

NS_ASSUME_NONNULL_END
