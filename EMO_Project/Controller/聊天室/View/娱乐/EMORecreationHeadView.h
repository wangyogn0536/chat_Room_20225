//
//  EMORecreationHeadView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMORecreationHeadViewBlock)(CGFloat viewHeight);
@interface EMORecreationHeadView : EMOBaseView

@property (nonatomic, copy) EMORecreationHeadViewBlock   refreshViewBlock;

@property (nonatomic, strong) NSArray   * listArr;

@property (nonatomic, strong) NSArray   * bannerArr;

@end

NS_ASSUME_NONNULL_END
