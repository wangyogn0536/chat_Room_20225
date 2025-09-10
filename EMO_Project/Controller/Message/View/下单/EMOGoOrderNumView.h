//
//  EMOGoOrderNumView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOGoOrderNumViewBlock)(NSString *numberStr);
@interface EMOGoOrderNumView : EMOBaseView

@property (nonatomic, copy)EMOGoOrderNumViewBlock changeNumBlock;

@end

NS_ASSUME_NONNULL_END
