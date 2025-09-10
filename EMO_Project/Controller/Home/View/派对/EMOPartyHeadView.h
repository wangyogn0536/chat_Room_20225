//
//  EMOPartyHeadView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOPartyHeadViewBlock)(NSInteger index);
@interface EMOPartyHeadView : EMOBaseView

@property (nonatomic, copy) EMOPartyHeadViewBlock   menuActionBlock;

@property (nonatomic, strong) NSArray   * listArr;

@end

NS_ASSUME_NONNULL_END
