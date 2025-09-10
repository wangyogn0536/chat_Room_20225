//
//  EMOChatTalkView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOChatTalkView : EMOSheetAnimationView

@property (nonatomic, strong) id currentCallSection;


-(instancetype)initWithFrame:(CGRect)frame PlayAudio:(BOOL)play orderModel:(EMOOrderModel *)model;

//-(void)startAnimation;
//- (void)closeView;

@end

NS_ASSUME_NONNULL_END
