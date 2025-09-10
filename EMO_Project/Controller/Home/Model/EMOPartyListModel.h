//
//  EMOPartyListModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOPartyListModel : EMOBaseModel

@property (nonatomic, strong) NSString   * typeIndenti;
///新厅
@property (nonatomic, strong) NSArray   * xtTjArray;
///扩列
@property (nonatomic, strong) NSArray   * klTjArray;
///达人
@property (nonatomic, strong) NSArray   * userTjArray;

@property (nonatomic, strong) EMOBaseModel   * normalModel;

@end

NS_ASSUME_NONNULL_END
