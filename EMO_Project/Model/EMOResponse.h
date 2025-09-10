//
//  EMOResponse.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOResponse : EMOBaseModel

typedef void(^callBack)(EMOResponse *response);

/**
 * 状态码
 * 请求Http返回的状态码
 */
@property (assign, nonatomic) NSInteger code;
/**
 * 提示信息
 * 请求http返回的提示信息
 */
@property (strong, nonatomic) NSString * msg;
/**
 * 返回数据
 * 请求http返回的业务原数据
 */
@property (strong, nonatomic) id data;

/**
 * 包含框架的源数据, (为业务中兼容不规范的问题)
 */
@property (strong, nonatomic) id originData;

/** <#statements#>  */
@property (nonatomic, copy) NSDictionary   * pageinfo;

/** 判断返回的状态是否为成功 */
- (BOOL)isSucc;

@end

NS_ASSUME_NONNULL_END
