//
//  EMOGoOrderRemarkView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOBaseView.h"

#import "EMOOrderInputView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOGoOrderRemarkView : EMOBaseView

@property(nonatomic,copy)NSString * contentStr;

@property(nonatomic,strong)EMOOrderInputView * textView;

@end

NS_ASSUME_NONNULL_END
