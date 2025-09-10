//
//  EMOFamilyPeopleCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/4/6.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOFamilyPeopleCell : EMOBaseTableCell

/// 族长 User ID
@property (nonatomic, assign) NSInteger    user_id;
/// <#statements#>
@property (nonatomic, assign) NSInteger    guild_id;

/// <#statements#>
@property (nonatomic, copy) void(^remoGuildUserSuccessBlock) (void);

@end

NS_ASSUME_NONNULL_END
