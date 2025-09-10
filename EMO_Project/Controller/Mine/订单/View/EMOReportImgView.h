//
//  EMOReportImgView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/20.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMOReportImgViewBlock)(NSMutableArray * dataArray);

@interface EMOReportImgView : EMOBaseView

@property(copy,nonatomic)EMOReportImgViewBlock dataArrayBlock;

@end

NS_ASSUME_NONNULL_END
