//
//  EMOKuoLieHeadView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOKuoLieHeadViewBlock)(NSInteger index);

@interface EMOKuoLieHeadView : UIView

@property(nonatomic,strong)NSString * titleStr;

@property(nonatomic,copy)EMOKuoLieHeadViewBlock chooseBlock;

@end

NS_ASSUME_NONNULL_END
