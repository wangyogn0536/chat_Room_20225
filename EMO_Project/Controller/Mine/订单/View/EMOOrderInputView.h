//
//  EMOOrderInputView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOOrderInputViewBlock)(NSString * textStr);

@interface EMOOrderInputView : EMOBaseView

@property(nonatomic,assign)NSInteger maxInputCount;

@property(nonatomic,assign)BOOL canInput;

@property(nonatomic,assign)BOOL showNumLab;

@property(nonatomic,strong)NSString * textStr;

@property(nonatomic,strong)NSString * placeHolderStr;

@property(nonatomic,strong)NSString * inputStr;

@property(nonatomic,copy)EMOOrderInputViewBlock inputBlock;

@end

NS_ASSUME_NONNULL_END
