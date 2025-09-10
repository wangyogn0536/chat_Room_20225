//
//  EMOSearchNavView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/25.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOSearchNavViewTapBlock)(NSString * searchStr);
typedef void(^EMOSearchNavViewBackBlock)(void);

@interface EMOSearchNavView : UIView


@property (nonatomic, strong) NSString * textStr;

///清空文本回调
@property (nonatomic, copy) EMOSearchNavViewBackBlock clearActionBlock;

@property (nonatomic, copy) EMOSearchNavViewTapBlock searchActionBlock;

-(void)becomeFirstResponder;
-(void)resignFirstResponder;

@end

NS_ASSUME_NONNULL_END
