//
//  EMOFanPaiView.h
//  EMO_Project
//
//  Created by 有事明天说 on 2025/9/7.
//

#import "EMOGameAnimationView.h"
#import "EMORoundItemView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOFanPaiView : EMOGameAnimationView
/** statements  */
@property (nonatomic, strong) UILabel   * totlaPriceLab;


@property (nonatomic, assign) NSInteger    count;

@property (nonatomic, strong) EMOLotteryModel   * resultModel;

@property (nonatomic, copy) NSString   * rule;

@property (nonatomic, strong) UILabel   * priceLab1;
@property (nonatomic, strong) UILabel   * priceLab2;
@property (nonatomic, strong) UILabel   * priceLab3;

@property (nonatomic, strong) NSMutableArray   * itemArr;

-(void)animationBeginAction;
@end

NS_ASSUME_NONNULL_END
