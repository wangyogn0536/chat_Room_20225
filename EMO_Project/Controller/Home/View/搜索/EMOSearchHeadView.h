//
//  EMOSearchHeadView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/24.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^UpdateTagFinishBlock)(CGFloat height);

@interface EMOSearchHeadView : EMOBaseView

@property (nonatomic,strong) NSArray *tagArray;

@property(nonatomic,copy)UpdateTagFinishBlock updateBlock;

@end

NS_ASSUME_NONNULL_END
