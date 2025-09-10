//
//  EMODaShenListSingleView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMODaShenListSingleViewBlock)(void);

typedef void(^EMODaShenListSingleViewSwitchBlock)(BOOL isOpen);

typedef void(^EMODaShenListSingleViewSwitchTagBlock)(NSInteger viewTag,BOOL isOpen);

@interface EMODaShenListSingleView : EMOBaseView

-(instancetype)initWithIsSwitch:(BOOL)isSwitch;

/// 是否开启
@property(assign,nonatomic)BOOL isOpen;
@property(nonatomic,copy)NSString * titleStr;

@property(nonatomic,copy)NSString * contentStr;

@property(copy,nonatomic)EMODaShenListSingleViewBlock actionBlock;

@property(copy,nonatomic)EMODaShenListSingleViewSwitchBlock switchBlock;

@property(copy,nonatomic)EMODaShenListSingleViewSwitchTagBlock switchTagBlock;

@end

NS_ASSUME_NONNULL_END
