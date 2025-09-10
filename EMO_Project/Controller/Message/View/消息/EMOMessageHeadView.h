//
//  EMOMessageHeadView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN
typedef void(^EMOMessageHeadViewBlock)(NSString * opertionStr);

@interface EMOMessageHeadView : EMOBaseView

@property (nonatomic, assign) NSInteger  systemNum;

@property (nonatomic, strong) NSString *  systemContext;

@property (nonatomic, strong) NSString *  systemTime;

@property (nonatomic, assign) NSInteger  systemOrderNum;

@property(copy,nonatomic)EMOMessageHeadViewBlock tapActionBlock;

@end

NS_ASSUME_NONNULL_END
