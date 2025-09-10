//
//  EMOCommentModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/26.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOCommentModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    id;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * text;
/** 点赞数量  */
@property (nonatomic, assign) NSInteger    fabulous;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * created_at;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * nickname;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;
@property (nonatomic, copy) NSString   * avatar_frame;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    user_id;
/** 用户是否点赞  */
@property (nonatomic, assign) NSInteger    comment_fabulous;
/** 动态id  */
@property (nonatomic, assign) NSInteger    dynamic_id;
/** 是否还有评论  */
@property (nonatomic, assign) NSInteger    count;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    page;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    usid;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * usname;

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isMore;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray <EMOCommentModel *>  * children;

@end

NS_ASSUME_NONNULL_END
