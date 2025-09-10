//
//  EMOMineController+EMOMine.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMOMineController.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOMineController (EMOMine)

- (NSMutableArray *)items;

- (void)didSelectItemAtIndexTitle:(NSString *)title;

@end

NS_ASSUME_NONNULL_END
