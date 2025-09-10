//
//  EMORoomMusicListCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

typedef void(^EMORoomMusicListCellBlock)(NSIndexPath * path);
@interface EMORoomMusicListCell : EMOBaseTableCell

@property(nonatomic,copy)EMORoomMusicListCellBlock actionBlock;

@property(nonatomic,assign)NSInteger palyMusicId;

@property(nonatomic,assign)NSInteger isCollect;

@property(nonatomic,strong)EMOMusicModel * musicModel;

@end

NS_ASSUME_NONNULL_END
