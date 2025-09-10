//
//  EMOLiveRoomUserManagerChildView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserManagerChildView : EMOBaseView<JXCategoryListContentViewDelegate>

@property(nonatomic,strong)EMOUserInfo *model;

-(instancetype)initWithType:(EMOILiveRoomUserType)viewType;


@end

NS_ASSUME_NONNULL_END
