//
//  EMOShareSheetView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/10.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOShareSheetView : EMOSheetAnimationView

// type 3自己发布的动态
- (instancetype)initWithFrame:(CGRect)frame type:(NSInteger)type;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    ID;

@end

NS_ASSUME_NONNULL_END
