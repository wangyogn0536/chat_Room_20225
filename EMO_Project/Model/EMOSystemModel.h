//
//  EMOSystemModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSystemModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * user;
@property (nonatomic, copy) NSString   * content;
@property (nonatomic, copy) NSString   * img;
@property (nonatomic, copy) NSString   * created_at;
@property (nonatomic, copy) NSString   * title;
@property (nonatomic, copy) NSString   * updated_at;

/** 网页页面  */
@property (nonatomic, copy) NSString   * url;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    id;

/** 0 不跳转 1跳转 2跳房间（url = roomid） */
@property (nonatomic, assign) NSInteger    jump_type;
@property (nonatomic, assign) NSInteger    user_id;
@property (nonatomic, assign) NSInteger    type;

/** 1纯文本(title content) 2纯图（img）3图文  */
@property (nonatomic, assign) NSInteger    notice_type;

@end

NS_ASSUME_NONNULL_END
