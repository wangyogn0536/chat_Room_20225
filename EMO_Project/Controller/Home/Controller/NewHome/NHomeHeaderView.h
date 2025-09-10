//
//  NHomeHeaderView.h
//  EMO_Project
//
//  Created by 有事明天说 on 2025/8/29.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface NHomeHeaderView : UIView
@property(nonatomic ,strong)NSMutableArray * topArray;
@property(nonatomic ,strong)NSMutableArray * dataArray;
//@property(nonatomic , strong) (void)(^joinRoomBlock)(EMOHomeRoomModel *selectedModel);
@property(nonatomic, strong) void(^joinRoomBlock)(EMOHomeRoomModel *selectedModel);
@end

NS_ASSUME_NONNULL_END
