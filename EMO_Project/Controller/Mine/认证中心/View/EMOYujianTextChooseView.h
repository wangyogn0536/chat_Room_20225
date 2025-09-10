//
//  EMOYujianTextChooseView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOYujianTextChooseView : EMOBaseView

@property(nonatomic,copy)NSString * titleStr;

@property(nonatomic,copy)NSString * contentStr;

@property(nonatomic,assign)BOOL hiddenArrow;

@end

NS_ASSUME_NONNULL_END
