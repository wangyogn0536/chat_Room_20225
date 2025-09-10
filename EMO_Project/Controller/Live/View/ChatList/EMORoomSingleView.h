//
//  EMORoomSingleView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/6.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomSingleView : EMOSheetAnimationView

/** user id  */
@property (nonatomic, copy) NSString   * user_id;
/** name  */
@property (nonatomic, copy) NSString   * nickName;

- (instancetype)initWithFrame:(CGRect)frame user_id:(NSString *)user_id name:(NSString *)nickName;

@end

NS_ASSUME_NONNULL_END
