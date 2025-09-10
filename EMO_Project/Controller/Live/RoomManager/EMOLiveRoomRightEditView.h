//
//  EMOLiveRoomRightEditView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomRightEditView : EMOBaseView

//需创建view
@property (nonatomic,strong) UIView * mainView;
@property (nonatomic,assign) CGFloat hiddenHeight;

- (void)startAnimation;

- (void)closeView;

@end

NS_ASSUME_NONNULL_END
