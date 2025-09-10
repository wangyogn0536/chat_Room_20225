//
//  EMOYuJianVoiceView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOYuJianVoiceView : EMOBaseView

@property(nonatomic,strong)NSString * voiceUrl;

-(void)stopPlay;

@end

NS_ASSUME_NONNULL_END
