//
//  NSArray+EMOArray.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "NSArray+EMOArray.h"

@implementation NSArray (EMOArray)

- (id)objectOrNilAtIndex:(NSUInteger)index {
    return [self containsIndex:index] ? [self objectAtIndex:index] : nil;
}

- (BOOL)containsIndex:(NSUInteger)index {
    return index < [self count];
}

- (NSArray *)randomArrayForCount:(NSInteger)count {
    NSInteger maxCount = count > self.count ? self.count : count;
    NSMutableArray *arr = [NSMutableArray arrayWithArray:self];
    NSMutableArray *resultArr = [NSMutableArray array];
    if (maxCount > 0) {
        for (NSInteger i = 0; i < maxCount; i++) {
            NSInteger ran = arc4random() % (self.count - i);
            [resultArr addObject:[arr objectAtIndex:ran]];
            [arr removeObjectAtIndex:ran];
        }
    }
    return resultArr;
}

@end

@implementation NSMutableArray (EMOMArray)

- (void)addObjectOrNil:(id)anObject {
    if (anObject) {
        [self addObject:anObject];
    }
}

- (BOOL)insertObjectOrNil:(id)anObject atIndex:(NSUInteger)index {
    if (anObject && index <= [self count]) {
        [self insertObject:anObject atIndex:index];
        return YES;
    }
    return NO;
}

- (BOOL)replaceObjectAtIndex:(NSUInteger)index withObjectOrNil:(id)anObject {
    if (anObject && index < [self count]) {
        [self replaceObjectAtIndex:index withObject:anObject];
        return YES;
    }
    return NO;
}

@end

