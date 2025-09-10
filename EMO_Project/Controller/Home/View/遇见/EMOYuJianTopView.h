//
//  EMOYuJianTopView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOYuJianTopViewBlock)(void);
@interface EMOYuJianTopView : EMOBaseView

@property(nonatomic,copy)EMOYuJianTopViewBlock  closeBlock;

@end

NS_ASSUME_NONNULL_END
