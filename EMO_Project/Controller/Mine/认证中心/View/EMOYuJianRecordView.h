//
//  EMOYuJianRecordView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOYuJianRecordViewBlock)(void);

@interface EMOYuJianRecordView : EMOBaseView

@property(nonatomic,strong)NSString * pathStr;

@property(nonatomic,copy)EMOYuJianRecordViewBlock  actionBlock;

-(void)invalidateRecord;

@end

NS_ASSUME_NONNULL_END
