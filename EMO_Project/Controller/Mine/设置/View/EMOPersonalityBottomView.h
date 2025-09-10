//
//  EMOPersonalityBottomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/26.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOPersonalityBottomView : EMOBaseView

- (instancetype)initType:(EMOMainpersonalityType)type;

- (void)setChooseAction:(EMODecorateModel *)model;

/** 我的背包  */
@property (nonatomic, assign) BOOL    isMyBox;

@end

NS_ASSUME_NONNULL_END
