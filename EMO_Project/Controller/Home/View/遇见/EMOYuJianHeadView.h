//
//  EMOYuJianHeadView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/10.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN
typedef void(^EMOYuJianHeadViewBlock)(NSInteger type);

@interface EMOYuJianHeadView : EMOBaseView

@property(copy,nonatomic)EMOYuJianHeadViewBlock loveChangeBlock;
@property(copy,nonatomic)EMOYuJianHeadViewBlock sexChangeBlock;


@end

NS_ASSUME_NONNULL_END
