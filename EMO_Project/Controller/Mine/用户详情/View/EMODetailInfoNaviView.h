//
//  EMODetailInfoNaviView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/25.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMODetailInfoNaviView : EMOBaseView

@property (nonatomic, strong) UIButton   * rightBtn;
/* <#statements#> **/
@property (nonatomic, strong) UILabel   * titleLab;
/** 我的背包  */
@property (nonatomic, assign) BOOL    isMyBox;

- (void)mainTableViewDidScrollOffset:(CGFloat)offset;

@end

NS_ASSUME_NONNULL_END
