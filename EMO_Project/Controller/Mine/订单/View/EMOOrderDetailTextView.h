//
//  EMOOrderDetailTextView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOOrderDetailTextView : EMOBaseView

@property(nonatomic,assign)BOOL isCopy;
@property(nonatomic,copy)NSString * titleStr;
@property(nonatomic,copy)NSString * contentStr;

@end

NS_ASSUME_NONNULL_END
