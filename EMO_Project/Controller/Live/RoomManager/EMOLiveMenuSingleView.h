//
//  EMOLiveMenuSingleView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOLiveMenuSingleView : EMOBaseView

@property(nonatomic,strong)NSString * contentStr;

-(void)setTagHidden:(BOOL)isHidden;

@end

NS_ASSUME_NONNULL_END
