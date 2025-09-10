//
//  EMOLameTool.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/10/13.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface EMOLameTool : NSObject

//cafFilePath为caf文件本地地址，mp3FilePath为要保存mp3文件的本地地址
+ (BOOL)audioPCMtoMP3:(NSString *)cafFilePath mp3FilePath:(NSString *)mp3FilePath;

@end

NS_ASSUME_NONNULL_END
