//
//  EMORefreshHeader.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/20.
//

#import "EMORefreshHeader.h"

@implementation EMORefreshHeader

- (void)prepare{
    [super prepare];
    //GIF数据
//    NSArray * idleImages = [self getRefreshingImagesIdleIndex:1 endIndex:17];
//    NSArray * refreshingImages = [self getGirlRefreshingImageArrayWithStartIndex:2 endIndex:17];
//
//    //普通状态
//    [self setImages:idleImages forState:MJRefreshStateIdle];
//    //即将刷新状态
//    [self setImages:refreshingImages forState:MJRefreshStatePulling];
//    //正在刷新状态
//    [self setImages:refreshingImages forState:MJRefreshStateRefreshing];
}

- (void)placeSubviews {
    [super placeSubviews];
    //隐藏状态显示文字
//    self.stateLabel.hidden = YES;
//    //隐藏更新时间文字
    self.lastUpdatedTimeLabel.hidden = YES;

}

#pragma mark - 获取资源图片
//- (NSArray *)getRefreshingImagesIdleIndex:(NSInteger)startIndex endIndex:(NSInteger)endIndex {
//    NSMutableArray * imageArray = [NSMutableArray array];
//    for (NSUInteger i = startIndex; i <= endIndex; i++) {
//        UIImage * image = [UIImage imageNamed:[NSString stringWithFormat:@"st_refresh_%zd.png",i]];
//        if (image) {
//            [imageArray addObject:image];
//        }
//    }
//    return imageArray;
//}

#pragma mark - 获取资源图片
//- (NSArray *)getGirlRefreshingImageArrayWithStartIndex:(NSInteger)startIndex endIndex:(NSInteger)endIndex {
//    NSMutableArray * imageArray = [NSMutableArray array];
//    for (NSUInteger i = startIndex; i <= endIndex; i++) {
//        UIImage * image = [UIImage imageNamed:[NSString stringWithFormat:@"st_houzi_n_%zd.png",i]];
//        if (image) {
//            [imageArray addObject:image];
//        }
//    }
//    return imageArray;
//}


@end
