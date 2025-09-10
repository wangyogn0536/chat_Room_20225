//
//  EMOMoraListModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/11.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMoraListModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatar;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * nickname;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    end_time;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    num;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    user_id;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    game_id;

@end

NS_ASSUME_NONNULL_END
