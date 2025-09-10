//
//  EMOMusicModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMusicModel : EMOBaseModel

@property (nonatomic, copy) NSString   * name;

@property (nonatomic, copy) NSString   * author;

@property (nonatomic, copy) NSString   * resource_url;

@property (nonatomic, assign) NSInteger    musicId;

@property (nonatomic, assign) BOOL    is_collect;

@end

NS_ASSUME_NONNULL_END
