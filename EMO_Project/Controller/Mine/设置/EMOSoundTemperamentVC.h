//
//  EMOSoundTemperamentVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/9.
//

#import "EMOBaseController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSoundTemperamentVC : EMOBaseController

@property (nonatomic, copy) void(^saveSoundIdentificationBack) (NSString *soundPath, int time);


@end

NS_ASSUME_NONNULL_END
