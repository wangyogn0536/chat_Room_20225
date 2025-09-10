//
//  EMOGiftUsersView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGiftUsersView : EMOBaseView


/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * selectArr;

- (instancetype)initUser:(EMOUserInfo *)hostUser;

- (void)refreshWheatUsersAction;

@property (nonatomic, strong) EMOUserInfoModel *userModel;

@property (nonatomic, strong) NSArray   * wheatUserArray;

@end

NS_ASSUME_NONNULL_END
