//
//  EMORoundPanView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOGameAnimationView.h"
#import "EMORoundItemView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoundPanView : EMOGameAnimationView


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
