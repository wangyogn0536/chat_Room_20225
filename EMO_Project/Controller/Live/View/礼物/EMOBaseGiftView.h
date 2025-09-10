//
//  EMOBaseGiftView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOSheetAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void (^sendValuesBlock)(BOOL isSucc);

@class EMOGiftModel;

@protocol EMOGiftViewDelegate <NSObject>

@optional

- (void)_viewSelect:(EMOGiftModel *)model view:(UIView *)startView num:(NSInteger)num users:(NSMutableArray *)user giftType:(EMORoomGiftType)type success:(sendValuesBlock)succ;

- (void)_viewSelect:(NSMutableArray *)boxArr view:(UIView *)startView users:(NSMutableArray *)user totlaPrice:(NSInteger)totlaPrice giftType:(EMORoomGiftType)type success:(sendValuesBlock)succ;

@end


@interface EMOBaseGiftView : EMOSheetAnimationView

- (instancetype)initWithFrame:(CGRect)frame user:(EMOUserInfo *)hostUser;

/** delegate  */
@property (nonatomic, weak) id<EMOGiftViewDelegate>    giftDelegate;

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isPersonal;

@property (nonatomic, strong) EMOUserInfoModel *userModel;

@property (nonatomic, strong) NSArray   * wheatUserArray;

@end

NS_ASSUME_NONNULL_END
