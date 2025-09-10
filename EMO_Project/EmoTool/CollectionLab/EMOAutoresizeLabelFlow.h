//
//  EMOAutoresizeLabelFlow.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^selectedHandler)(NSUInteger index,NSDictionary *dict);


@interface EMOAutoresizeLabelFlow : EMOBaseView

/** <#statements#>  */
@property (nonatomic, copy) void(^callBackViewHeightBlock) (CGFloat height);

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

- (instancetype)initWithFrame:(CGRect)frame topic:(BOOL)isTopic selectedHandler:(selectedHandler)handler;

- (void)reloadAllWithTitles:(NSMutableArray *)datas selectID:(NSInteger)ID;

@end

NS_ASSUME_NONNULL_END
