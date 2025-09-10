//
//  EMOCustomActionSheet.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/10.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOCustomActionSheet : UIView

- (instancetype)initWithOptionsArr:(NSArray*)optionsArr
                      cancelTitle:(NSString*)cancelTitle
                    selectedBlock:(void(^)(NSString *))selectedBlock
                      cancelBlock:(void(^)(void))cancelBlock;

/// <#statements#>
@property (nonatomic, strong) UIColor   * color;

@property (nonatomic, strong) UIColor   * backgroundColor;

@property (nonatomic, strong) NSString   * titleStr;

@end

NS_ASSUME_NONNULL_END
