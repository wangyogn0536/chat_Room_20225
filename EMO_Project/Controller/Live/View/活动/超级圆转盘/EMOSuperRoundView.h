//
//  EMOSuperRoundView.h
//  iOS_Project
//
//  Created by 张维 on 2021/11/24.
//

#import "EMOGameAnimationView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSuperRoundView : EMOGameAnimationView

/** <#statements#>  */
@property (nonatomic, strong) UILabel   * totlaPriceLab;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    count;
/** <#statements#>  */
@property (nonatomic, strong) EMOLotteryModel   * resultModel;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * rule;

@property (nonatomic, strong) UILabel   * priceLab1;
@property (nonatomic, strong) UILabel   * priceLab2;
@property (nonatomic, strong) UILabel   * priceLab3;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * itemArr;

-(void)animationBeginAction;

@end

NS_ASSUME_NONNULL_END
