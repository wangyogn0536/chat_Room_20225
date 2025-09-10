//
//  EMODetailUserInfoView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOBaseView.h"
#import <JXPagingView/JXPagerView.h>

NS_ASSUME_NONNULL_BEGIN
@class EMOUserInfoModel;
@interface EMODetailUserInfoView : EMOBaseView<JXPagerViewListViewDelegate>

@property (nonatomic, strong) EMOUserInfoModel *infoModel;


@end

NS_ASSUME_NONNULL_END
