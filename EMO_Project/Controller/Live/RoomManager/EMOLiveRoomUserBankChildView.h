//
//  EMOLiveRoomUserBankChildView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserBankChildView : EMOBaseView<JXCategoryListContentViewDelegate>

@property (nonatomic, assign) NSInteger    index;
@property (nonatomic, strong) NSString *   roomId;

@end

NS_ASSUME_NONNULL_END
