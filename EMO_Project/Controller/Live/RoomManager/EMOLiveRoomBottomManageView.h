//
//  EMOLiveRoomBottomManageView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomBottomManageView : EMOSheetAnimationView

@property(nonatomic,strong)EMORoomModel * roomModel;
@property(nonatomic,strong)EMORCRoomInfoModel * rcRoomModel;
@property (nonatomic, strong) RCVoiceRoomInfo   * roomInfo;

- (instancetype)initWithFrame:(CGRect)frame isHost:(BOOL)isHost roomTemplateType:(EMORoomTemplateType)template_type;

@end

NS_ASSUME_NONNULL_END
