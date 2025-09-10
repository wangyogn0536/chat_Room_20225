//
//  EMOSkillVoiceModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/15.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSkillVoiceModel : EMOBaseModel

@property (nonatomic, copy) NSString   * voiceId;
///名称
@property (nonatomic, copy) NSString   * name;

@property (nonatomic, copy) NSString   * created_at;

@property (nonatomic, copy) NSString   * status;

@end

NS_ASSUME_NONNULL_END
