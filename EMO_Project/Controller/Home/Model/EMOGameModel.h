//
//  EMOGameModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/1.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGameModel : EMOBaseModel

@property (nonatomic, copy) NSString   * gameId;

@property (nonatomic, copy) NSString   * name;

@property (nonatomic, copy) NSString   * icon_url;

@end

NS_ASSUME_NONNULL_END
