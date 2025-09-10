//
//  EMOLiveRoomUserBankListView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveRoomUserBankListView : UIView<JXCategoryListContentViewDelegate>

@property (nonatomic, assign) NSInteger    index;

@property (nonatomic, assign) NSInteger    type;

@end

NS_ASSUME_NONNULL_END
