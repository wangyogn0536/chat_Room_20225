//
//  NSArray+EMOArray.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface NSArray (EMOArray)
- (id)objectOrNilAtIndex:(NSUInteger)index;
- (BOOL)containsIndex:(NSUInteger)index;

- (NSArray *)randomArrayForCount:(NSInteger)count;

@end

@interface NSMutableArray (EMOMArray)

- (void)addObjectOrNil:(id)anObject;
- (BOOL)insertObjectOrNil:(id)anObject atIndex:(NSUInteger)index;
- (BOOL)replaceObjectAtIndex:(NSUInteger)index withObjectOrNil:(id)anObject;

@end
NS_ASSUME_NONNULL_END
