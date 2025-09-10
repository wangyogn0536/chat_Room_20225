//
//  EMOCreatRoomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/7.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOCreatRoomViewBlock)(NSString * chooseChannleId,NSString * chooseChannleName);
@interface EMOCreatRoomView : EMOSheetAnimationView

@property(nonatomic,assign)NSInteger maxCount;

@property(nonatomic,copy)EMOCreatRoomViewBlock chooseBlock;

- (instancetype)initWithFrame:(CGRect)frame isChooseModel:(BOOL)isChoose;

@end

NS_ASSUME_NONNULL_END
