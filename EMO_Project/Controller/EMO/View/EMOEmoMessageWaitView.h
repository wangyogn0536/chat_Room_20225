//
//  EMOEmoMessageWaitView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOEmoMessageWaitViewBackBlock)(void);

typedef void(^EMOEmoMessageWaitViewBlock)(EMOUserInfo * userModel);

@interface EMOEmoMessageWaitView : EMOBaseView

@property(nonatomic,strong)NSString * inputStr;

@property(nonatomic,strong)NSString * noteIdStr;

@property(nonatomic,strong)NSString * noteSendTime;

@property(nonatomic,assign)NSInteger  second;

@property (nonatomic, strong) NSMutableArray  *listArray;

@property(nonatomic,copy)EMOEmoMessageWaitViewBackBlock backBlock;

@property(nonatomic,copy)EMOEmoMessageWaitViewBlock chooseBlock;

- (void)startAnimation;

- (void)showTenSecondTipImg;

@end

NS_ASSUME_NONNULL_END
