//
//  EMOCreatRoomFloatingView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOCreatRoomFloatingViewBlock)(void);

@interface EMOCreatRoomFloatingView : EMOBaseView

@property(nonatomic,copy)EMOCreatRoomFloatingViewBlock touchActionBlock;

@end

NS_ASSUME_NONNULL_END
