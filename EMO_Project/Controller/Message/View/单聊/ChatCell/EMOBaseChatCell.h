//
//  EMOBaseChatCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOBaseChatCell : EMOBaseTableCell

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * avatarView;
/** <#statements#>  */
@property (nonatomic, strong) UIView   * view;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * unRedLab;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * titleLab;
/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * imgView;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * voiceBtn;
/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * voiceImg;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * voiceLab;

/** <#statements#>  */
@property (nonatomic, strong) RCMessage   * message;

/** <#statements#>  */
@property (nonatomic, strong) UIActivityIndicatorView *activityIndicator;

/** <#statements#>  */
@property (nonatomic, assign) time_t    time;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger  userID;

/** 聊天气泡  */
@property (nonatomic, strong) UIImageView   * bubblesView;

- (void)onUserInfoUpdate:(NSNotification *)notification;

@end

NS_ASSUME_NONNULL_END
