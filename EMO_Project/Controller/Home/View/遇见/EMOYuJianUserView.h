//
//  EMOYuJianUserView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/29.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOYuJianUserView : EMOBaseView

@property(nonatomic,copy)NSString * userAvaStr;
@property(nonatomic,copy)NSString * userNameStr;

- (void)playSpeakShowSVGAAction;

@end

NS_ASSUME_NONNULL_END
