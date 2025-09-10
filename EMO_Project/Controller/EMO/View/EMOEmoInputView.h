//
//  EMOEmoInputView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOEmoInputViewBlock)(void);
typedef void(^EMOEmoInputViewContentBlock)(NSString * contentStr);
typedef void(^EMOEmoInputViewChangeBlock)(BOOL selected);

@interface EMOEmoInputView : EMOBaseView

@property(nonatomic,strong)NSString * inputStr;

@property(nonatomic,copy)EMOEmoInputViewChangeBlock lgStatesChangeBlock;

@property(nonatomic,copy)EMOEmoInputViewContentBlock contentBlock;

@property(nonatomic,copy)EMOEmoInputViewBlock publicBlock;

-(void)textResignFirstResponder;
@end

NS_ASSUME_NONNULL_END
