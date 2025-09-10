//
//  EMOImageVideoModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/20.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOImageVideoModel : EMOBaseModel

///1 视频 2 图片
@property(assign,nonatomic)NSInteger type;

//一个视频
@property(strong,nonatomic)PHAsset * videoAsset;

/** 视频 音频地址  */
@property (nonatomic, copy) NSString    *pathStr;

///图片/缩略图
@property (nonatomic, strong)UIImage *coverImage;



@end

NS_ASSUME_NONNULL_END
