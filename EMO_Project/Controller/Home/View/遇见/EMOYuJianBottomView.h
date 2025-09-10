//
//  EMOYuJianBottomView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOBaseView.h"

#import "EMOYujianCardModel.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOYuJianBottomViewBlock)(void);

@interface EMOYuJianBottomView : EMOBaseView

@property(nonatomic,strong)EMOYujianCardModel * cardModel;

@property(nonatomic,assign)NSInteger is_order;

@property(copy,nonatomic)EMOYuJianBottomViewBlock tapActionBlock;

@end

NS_ASSUME_NONNULL_END
