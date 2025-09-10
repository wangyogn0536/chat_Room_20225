//
//  EMOFocusView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOFocusViewBlock)(void);
@interface EMOFocusView : UIView

@property(nonatomic,copy)EMOFocusViewBlock  focusBlock;
@property(nonatomic,copy)EMOFocusViewBlock  closeBlock;

@end

NS_ASSUME_NONNULL_END
